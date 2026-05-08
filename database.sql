CREATE TABLE genders(
    gender_id INT NOT NULL PRIMARY KEY,
    gender_name VARCHAR(255) NOT NULL,
);
INSERT INTO `genders` (`gender_id`, `gender_name`) VALUES ('1', 'Мужчина');
INSERT INTO `genders` (`gender_id`, `gender_name`) VALUES ('2', 'Женщина');

CREATE TABLE privacy_levels(
    privacy_level_id INT NOT NULL PRIMARY KEY,
    privacy_level_name VARCHAR(25) NOT NULL,
    privacy_level_description TEXT,
);
INSERT INTO `privacy_levels` (`privacy_level_id`, `privacy_level_name`, `privacy_level_description`) VALUES ('1', 'public', 'Видят все пользователи (даже неавторизованные): ФИО, даты, место рождения, краткая биография, фото');
INSERT INTO `privacy_levels` (`privacy_level_id`, `privacy_level_name`, `privacy_level_description`) VALUES ('2', 'private', 'Видит только владелец записи и явно указанные редакторы: Минимальная информация (ФИО + год), остальное скрыто');
INSERT INTO `privacy_levels` (`privacy_level_id`, `privacy_level_name`, `privacy_level_description`) VALUES ('3', 'family', 'Видят только авторизованные пользователи, добавленные в древо: Полная информация, включая контакты, биографию, связи');
INSERT INTO `privacy_levels` (`privacy_level_id`, `privacy_level_name`, `privacy_level_description`) VALUES ('4', 'hidden', 'Видит никто, кроме администратора/создателя: Запись существует в БД, но не отображается в поиске и графе');

CREATE TABLE relationship_types(
    relationship_type_id INT NOT NULL PRIMARY KEY,
    relationship_type_name VARCHAR(255) NOT NULL,
);
INSERT INTO `relationship_types` (`relationship_type_id`, `relationship_type_name`) VALUES ('1', 'В браке');
INSERT INTO `relationship_types` (`relationship_type_id`, `relationship_type_name`) VALUES ('2', 'В разводе');


CREATE TABLE people(
    human_uuid INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    patronymic VARCHAR(255),
    gender_id INT NOT NULL,
    CONSTRAINT fk_gender FOREIGN KEY (gender_id) REFERENCES genders(gender_id,
    biography_short TEXT,
    biography_full TEXT,
    profession VARCHAR(255),
    birth_date DATE,
    birth_date_accuracy VARCHAR(255),
    birth_place TEXT,
    death_date DATE,
    death_date_accuracy VARCHAR(255),
    death_place TEXT,
    photo_url VARCHAR(255),
    photo_url_small VARCHAR(255),
    photo_size BIGINT,
    privacy_level INT NOT NULL,
    CONSTRAINT fk_privacy_level FOREIGN KEY (privacy_level) REFERENCES privacy_levels(privacy_level_id),
    mother_id INT,
    father_id INT,
    source_type VARCHAR(255),
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW(),
);

CREATE TABLE users(
    user_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(255) NOT NULL,
    phone_number VARCHAR(255),
    password_hash VARCHAR(255) NOT NULL,
    access_level INT NOT NULL,
    CONSTRAINT fk_access_level FOREIGN KEY (access_level) REFERENCES privacy_levels(privacy_level_id),
    vk_link VARCHAR(255),
    telegram_link VARCHAR(255),
    instagram_link VARCHAR(255),
    ok_link VARCHAR(255),
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW(),
);

CREATE TABLE relationships(
    relationship_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    partner1_id INT NOT NULL,
    partner2_id INT NOT NULL,
    CONSTRAINT fk_partner1 FOREIGN KEY (partner1_id) REFERENCES people(human_uuid),
    CONSTRAINT fk_partner2 FOREIGN KEY (partner2_id) REFERENCES people(human_uuid),
    relationship_type_id INT NOT NULL,
    CONSTRAINT fk_relationship_type FOREIGN KEY (relationship_type_id) REFERENCES relationship_types(relationship_type_id),
    started_at DATE,
    ended_at DATE,
    is_current BOOLEAN,
    notes TEXT,
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW(),
);
