CREATE TABLE `products`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `code` BIGINT NOT NULL,
    `name` TEXT NOT NULL,
    `price` DECIMAL(8, 2) NOT NULL,
    `entry date` DATE NOT NULL,
    `brand` TEXT NOT NULL,
    `stock available` BIGINT NOT NULL
);
CREATE TABLE `invoices`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `invoice number` BIGINT NOT NULL,
    `purchase date` DATE NOT NULL,
    `buyer email` TEXT NOT NULL,
    `total amount` DECIMAL(8, 2) NOT NULL
);
CREATE TABLE `products per invoice`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `quantity` BIGINT NOT NULL,
    `total amount` DECIMAL(8, 2) NOT NULL,
    `products_id` BIGINT NOT NULL,
    `invoices_id` BIGINT NOT NULL
);
CREATE TABLE `shopping cart`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `buyer email` TEXT NOT NULL
);
CREATE TABLE `products shopping cart`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `products_id` BIGINT NOT NULL,
    `shopping cart_id` BIGINT NOT NULL
);
ALTER TABLE
    `products per invoice` ADD CONSTRAINT `products per invoice_products_id_foreign` FOREIGN KEY(`products_id`) REFERENCES `products`(`id`);
ALTER TABLE
    `products` ADD CONSTRAINT `products_id_foreign` FOREIGN KEY(`id`) REFERENCES `products shopping cart`(`products_id`);
ALTER TABLE
    `products shopping cart` ADD CONSTRAINT `products shopping cart_shopping cart_id_foreign` FOREIGN KEY(`shopping cart_id`) REFERENCES `shopping cart`(`id`);
ALTER TABLE
    `products per invoice` ADD CONSTRAINT `products per invoice_invoices_id_foreign` FOREIGN KEY(`invoices_id`) REFERENCES `invoices`(`id`);