#!/usr/bin/env bash
# Render the screenshots of the README with VHS (https://github.com/charmbracelet/vhs).
#
# The tape runs the Neovim of this machine with its real config, jdtls and the Spring Boot language
# server, and takes full frames into demo/raw. This script cuts the pictures in photos/ out of them.
#
# The demo project is a throwaway folder, built again at each run: a small Spring shop in a git
# repository of its own (one commit, one changed file, one added file), so that the file tree and
# the sign column show their Git colours. Its path shows in the file tree, so keep it short: set
# DEMO_PROJECT to change it (the folder name must be `acme-shop`).
#
# The libraries of the demo project must be in the local Maven repository: Spring Boot 4.2.1 with
# spring-tx, spring-data-jpa and jakarta.persistence-api.
#
# The demo editor has a state folder of its own (XDG_STATE_HOME), next to the project. Thus the
# sessions, the undo files and the completion ranking of the daily editor stay as they are.
#
# Set KEEP_RAW=1 to keep the full frames in demo/raw.
set -euo pipefail

demo_dir="$(cd "$(dirname "$0")" && pwd)"
photos_dir="$(dirname "$demo_dir")/photos"
raw_dir="$demo_dir/raw"
export DEMO_PROJECT="${DEMO_PROJECT:-/tmp/acme-shop}"
demo_state="$DEMO_PROJECT-state"
data_dir="${XDG_DATA_HOME:-$HOME/.local/share}/nvim"
cache_dir="${XDG_CACHE_HOME:-$HOME/.cache}/nvim"

for tool in vhs ffmpeg git; do
    if ! command -v "$tool" >/dev/null; then
        echo "$tool is not on PATH" >&2
        exit 1
    fi
done
if [[ "$(basename "$DEMO_PROJECT")" != "acme-shop" ]]; then
    echo "DEMO_PROJECT must end with /acme-shop: the script deletes this folder" >&2
    exit 1
fi

# Write one Java file of the demo project from standard input.
java_file() { # java_file <Type>
    cat >"$DEMO_PROJECT/src/main/java/com/acme/order/$1.java"
}

build_project() {
    local sources="$DEMO_PROJECT/src/main/java/com/acme/order" final

    rm -rf "$DEMO_PROJECT" "$demo_state"
    mkdir -p "$sources" "$DEMO_PROJECT/src/main/resources" "$demo_state"

    cat >"$DEMO_PROJECT/pom.xml" <<'XML'
<?xml version="1.0" encoding="UTF-8"?>
<project xmlns="http://maven.apache.org/POM/4.0.0"
         xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:schemaLocation="http://maven.apache.org/POM/4.0.0 https://maven.apache.org/xsd/maven-4.0.0.xsd">
    <modelVersion>4.0.0</modelVersion>

    <groupId>com.acme</groupId>
    <artifactId>acme-shop</artifactId>
    <version>1.0.0</version>

    <properties>
        <maven.compiler.release>21</maven.compiler.release>
        <project.build.sourceEncoding>UTF-8</project.build.sourceEncoding>
    </properties>

    <dependencyManagement>
        <dependencies>
            <dependency>
                <groupId>org.springframework.boot</groupId>
                <artifactId>spring-boot-dependencies</artifactId>
                <version>4.2.1</version>
                <type>pom</type>
                <scope>import</scope>
            </dependency>
        </dependencies>
    </dependencyManagement>

    <dependencies>
        <dependency>
            <groupId>org.springframework.boot</groupId>
            <artifactId>spring-boot</artifactId>
        </dependency>
        <dependency>
            <groupId>org.springframework</groupId>
            <artifactId>spring-tx</artifactId>
        </dependency>
        <dependency>
            <groupId>org.springframework.data</groupId>
            <artifactId>spring-data-jpa</artifactId>
        </dependency>
        <dependency>
            <groupId>jakarta.persistence</groupId>
            <artifactId>jakarta.persistence-api</artifactId>
        </dependency>
    </dependencies>

    <build>
        <plugins>
            <plugin>
                <groupId>org.apache.maven.plugins</groupId>
                <artifactId>maven-compiler-plugin</artifactId>
                <version>3.15.0</version>
            </plugin>
        </plugins>
    </build>
</project>
XML

    printf 'target/\n' >"$DEMO_PROJECT/.gitignore"
    printf '# acme-shop\n\nA small shop service.\n' >"$DEMO_PROJECT/README.md"
    printf 'shop:\n  cleanup:\n    days: 30\n' >"$DEMO_PROJECT/src/main/resources/application.yaml"

    java_file Item <<'JAVA'
package com.acme.order;

public record Item(String name, long price, int count) {
}
JAVA

    java_file Coupon <<'JAVA'
package com.acme.order;

public record Coupon(String code, int percent) {

    public long apply(long sum) {
        return sum * percent / 100;
    }
}
JAVA

    java_file OrderStatus <<'JAVA'
package com.acme.order;

public enum OrderStatus {
    NEW,
    PAID,
    SHIPPED,
    CANCELLED
}
JAVA

    java_file Order <<'JAVA'
package com.acme.order;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import java.time.Instant;

@Entity
@Table(name = "orders")
public class Order {

    @Id
    @GeneratedValue
    private Long id;

    private long total;
    private OrderStatus status;
    private Instant created = Instant.now();

    protected Order() {
    }

    public Order(long total, OrderStatus status) {
        this.total = total;
        this.status = status;
    }

    public Long getId() {
        return id;
    }

    public long getTotal() {
        return total;
    }

    public OrderStatus getStatus() {
        return status;
    }

    public Instant getCreated() {
        return created;
    }
}
JAVA

    java_file OrderRepository <<'JAVA'
package com.acme.order;

import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

public interface OrderRepository extends JpaRepository<Order, Long> {

    @Query("""
            select o from Order o
            where o.status = :status and o.total >= :min
            order by o.created desc
            """)
    List<Order> findLarge(OrderStatus status, long min);
}
JAVA

    # overview.png shows lines 7 to 40; symbols.png shows lines 15 to 27.
    java_file OrderService <<'JAVA'
package com.acme.order;

import java.util.List;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/**
 * Places orders and keeps their totals.
 *
 * @see OrderRepository
 */
@Service
public class OrderService {

    private static final int MAX_ITEMS = 50;
    private static final String PREFIX = "order-";

    private final OrderRepository orders;
    private OrderStatus status = OrderStatus.NEW;

    public OrderService(OrderRepository orders) {
        this.orders = orders;
    }

    @Transactional
    public Order place(List<Item> items) {
        if (items.size() > MAX_ITEMS) {
            throw new IllegalStateException(PREFIX + "limit");
        }
        long total = 0;
        for (Item item : items) {
            total += item.price() * item.count();
        }
        return orders.save(new Order(total, status));
    }

    public List<Order> large(long min) {
        return orders.findLarge(OrderStatus.PAID, min);
    }
}
JAVA

    # javadoc.png shows lines 10 to 22, semantic-highlighting.png lines 22 to 32 and brackets.png
    # lines 34 to 45. A picture shows 48 columns from column 4.
    java_file PriceCalculator <<'JAVA'
package com.acme.order;

import java.util.List;
import java.util.Map;

public class PriceCalculator {

    private static final long FREE_FROM = 5_000;

    /**
     * Returns the total of an order in cents.
     *
     * <p>Applies the {@link Coupon} first.
     *
     * @param items the items of the order
     * @param coupon the coupon, or {@code null}
     * @return the total, never negative
     * @throws IllegalStateException if empty
     * @see Coupon#apply(long)
     */
    // NOTE: all prices are in cents
    long total(List<Item> items, Coupon coupon) {
        long sum = 0;
        for (Item item : items) {
            long price = item.price();
            int count = item.count();
            sum += price * count;
        }
        long discount = coupon.apply(sum);
        long shipping = sum > FREE_FROM ? 0 : 499;
        return sum - discount + shipping;
    }

    long[] totals(Map<String, List<Item>> carts) {
        long[] totals = new long[carts.size()];
        int index = 0;
        for (List<Item> items : carts.values()) {
            totals[index++] = sum(items);
        }
        return totals;
    }

    int[][] grid(int size) {
        return new int[size][size];
    }

    private long sum(List<Item> items) {
        return items.stream().mapToLong(Item::price).sum();
    }
}
JAVA

    # spring-strings.png shows lines 20 to 31.
    java_file OrderCleanup <<'JAVA'
package com.acme.order;

import jakarta.persistence.EntityManager;
import java.time.Duration;
import java.time.Instant;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.cache.annotation.CacheEvict;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

@Component
public class OrderCleanup {

    private final EntityManager em;

    public OrderCleanup(EntityManager em) {
        this.em = em;
    }

    @Value("${shop.cleanup.days:30}")
    private int days;

    @Scheduled(cron = "0 30 2 * * MON-FRI")
    @CacheEvict(value = "orders",
            condition = "#root.target.days > 7")
    public int removeOld() {
        return em.createQuery("""
                delete from Order o
                where o.status = 'CANCELLED'
                  and o.created < :limit
                """)
                .setParameter("limit", limit())
                .executeUpdate();
    }

    private Instant limit() {
        return Instant.now().minus(Duration.ofDays(days));
    }
}
JAVA

    # diagnostics.png shows lines 5 to 13, after the tape added a statement below `return`.
    java_file Vat <<'JAVA'
package com.acme.order;

public class Vat {

    private static final double RATE = 0.19;

    String of(Item item) {
        long net = item.price() * item.count();
        long vat = Math.round(net * RATE);
        vat = Math.max(vat, 1);
        return "%d ct".formatted(vat);
    }
}
JAVA

    # The git repository: the commit has an older OrderService.java and no Coupon.java.
    git -C "$DEMO_PROJECT" init -q -b main
    final="$(mktemp)"
    cp "$sources/OrderService.java" "$final"
    grep -v 'PREFIX = ' "$final" \
        | sed 's/PREFIX + "limit"/"limit"/; s/MAX_ITEMS = 50/MAX_ITEMS = 20/' >"$sources/OrderService.java"
    git -C "$DEMO_PROJECT" add -A -- . ':(exclude)src/main/java/com/acme/order/Coupon.java'
    git -C "$DEMO_PROJECT" -c user.name=acme -c user.email=acme@example.com -c commit.gpgsign=false \
        -c core.hooksPath=/dev/null commit -q -m "Add the order service"
    cp "$final" "$sources/OrderService.java"
    rm -f "$final"
    git -C "$DEMO_PROJECT" add src/main/java/com/acme/order/Coupon.java
}

# One cell of the terminal of the tape is 19 x 38 pixels, and the cell grid starts at (16, 17).
# A picture of the table has the proportions of the full screen (2527 x 1406). It is 950 x 528
# pixels for 48 columns and 13 rows of the screen at the most, and larger for more columns. The
# margin has the colour of the background.
picture() { # picture <frame> <picture> <column> <row> <columns> <rows> <background colour>
    local x=$((16 + $3 * 19)) y=$((17 + $4 * 38)) width=$(($5 * 19)) height=$(($6 * 38)) canvas
    canvas=$((width + 38 > 950 ? width + 38 : 950))
    ffmpeg -nostdin -loglevel error -y -i "$raw_dir/$1.png" -frames:v 1 -update 1 \
        -vf "crop=$width:$height:$x:$y,pad=$canvas:$((canvas * 528 / 950)):(ow-iw)/2:(oh-ih)/2:color=$7" \
        "$photos_dir/$2.png"
}

# A full screen without the border of the terminal.
screen() { # screen <frame> <picture>
    ffmpeg -nostdin -loglevel error -y -i "$raw_dir/$1.png" -frames:v 1 -update 1 \
        -vf "crop=2527:1406:16:17" "$photos_dir/$2.png"
}

build_project

# Keep the picker histories of snacks.nvim as they are: keep a copy of the history files and put
# them back after the render, with their times.
history_copy="$(mktemp -d)"
for file in "$data_dir"/snacks/*.history; do
    if [[ -f "$file" ]]; then
        cp -p "$file" "$history_copy/"
    fi
done

rm -rf "$raw_dir"
mkdir -p "$raw_dir" "$photos_dir"

# Without the tmux variables: a window key of the editor must not reach the tmux session of this
# shell. With a state folder of its own: see the head of this file.
(cd "$demo_dir" && env -u TMUX -u TMUX_PANE XDG_STATE_HOME="$demo_state" vhs screenshots.tape)

for file in "$history_copy"/*.history; do
    if [[ -f "$file" ]]; then
        cp -p "$file" "$data_dir/snacks/"
    fi
done
rm -rf "$history_copy"

# The state folder, and the entry of the Lua loader cache for a file in it (named with the path of
# the folder as given or with its real path, each `/` as `%2f`).
if [[ -d "$demo_state" ]]; then
    state_path="$(cd "$demo_state" && pwd -P)"
    rm -f "$cache_dir/luac/${demo_state//\//%2f}%2f"* "$cache_dir/luac/${state_path//\//%2f}%2f"*
    rm -rf "$demo_state"
fi

# State that the editor wrote for the demo folder outside its state folder: the list of harpoon
# (SHA-256 of the path) and the jdtls workspace (the folder name and the first 8 characters of
# that hash).
project_path="$(cd "$DEMO_PROJECT" && pwd -P)"
path_hash="$(printf '%s' "$project_path" | { sha256sum 2>/dev/null || shasum -a 256; } | cut -d' ' -f1)"
rm -f "$data_dir/harpoon/$path_hash.json"

# jdtls writes its workspace while it stops: wait for its process, then remove the folder.
workspace="jdtls/acme-shop-${path_hash:0:8}"
for _ in {1..30}; do
    pgrep -f "$workspace" >/dev/null || break
    sleep 1
done
rm -rf "${cache_dir:?}/$workspace"

# The pictures. The text of the editor starts at column 48 of the screen, a class member at
# column 52. Row 0 of the screen is the window bar, so line `topline` of a file is on row 1.
# The backgrounds of the editor and of the file tree, for the margins.
editor="0x191a1c"
tree="0x131314"
screen overview overview
picture overview symbols 52 9 48 13 "$editor"
picture overview file-tree 0 1 40 13 "$tree"
picture calculator-top javadoc 52 4 48 13 "$editor"
picture calculator-top semantic-highlighting 52 16 48 11 "$editor"
picture calculator-end brackets 52 4 48 12 "$editor"
picture cleanup spring-strings 52 4 48 12 "$editor"
picture vat diagnostics 52 5 54 9 "$editor"
screen completion completion
screen picker picker

if [[ -z "${KEEP_RAW:-}" ]]; then
    rm -rf "$raw_dir"
fi
