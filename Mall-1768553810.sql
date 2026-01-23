CREATE TABLE IF NOT EXISTS `mall` (
	`mall_id` int AUTO_INCREMENT NOT NULL UNIQUE,
	`mall_name` varchar(255) NOT NULL,
	`qr_code` int NOT NULL,
	PRIMARY KEY (`mall_id`)
);

CREATE TABLE IF NOT EXISTS `Stores` (
	`store_id` int AUTO_INCREMENT NOT NULL UNIQUE,
	`mall_id` int NOT NULL,
	`store_name` varchar(255) NOT NULL,
	PRIMARY KEY (`stare_id`)
);

CREATE TABLE IF NOT EXISTS `Products` (
	`product_id` int AUTO_INCREMENT NOT NULL UNIQUE,
	`product_name` varchar(255) NOT NULL,
	`store_id` int NOT NULL,
	`price` double NOT NULL,
	`product_isvalid` bool NOT NULL,
	PRIMARY KEY (`product_id`)
);

CREATE TABLE IF NOT EXISTS `Promotions` (
	`promotion_id` int AUTO_INCREMENT NOT NULL UNIQUE,
	`product_id` int NOT NULL,
	`promotion_date` date NOT NULL,
	`promotion_precent` int NOT NULL,
	PRIMARY KEY (`promotion_id`)
);


ALTER TABLE `Stores` ADD CONSTRAINT `Stores_fk1` FOREIGN KEY (`mall_id`) REFERENCES `mall`(`mall_id`);
ALTER TABLE `Products` ADD CONSTRAINT `Products_fk2` FOREIGN KEY (`store_id`) REFERENCES `Stores`(`stare_id`);
ALTER TABLE `Promotions` ADD CONSTRAINT `Promotions_fk1` FOREIGN KEY (`product_id`) REFERENCES `Products`(`product_id`);
