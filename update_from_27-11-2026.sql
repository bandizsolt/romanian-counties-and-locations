--
-- Update script for an installation that has the data of 27.11.2026.
-- It puts back the official form of the names that INS did not accept as mistakes (see changelog.md, 15.12.2026).
-- Data older than 27.11.2026: run update.sql instead, this file is not needed.
-- It works with both data files: upper case names stay upper case, title case names stay title case.
--

SET NAMES utf8mb4;

-- 1 when the installation has upper case names, 0 when it has title case names
SET @upper = (SELECT COUNT(*) = 0 FROM `#__romanian_locations` WHERE BINARY `location_name` <> BINARY UPPER(`location_name`));

START TRANSACTION;
UPDATE `#__romanian_locations` SET `county_code` = 1, `location_name` = IF(@upper, 'HANĂȘEȘTI', 'Hanășești'), `uat_siruta` = 4525, `uat_name` = IF(@upper, 'GÂRDA DE SUS', 'Gârda de Sus') WHERE `siruta` = 4605;
UPDATE `#__romanian_locations` SET `county_code` = 2, `location_name` = IF(@upper, 'CĂPĂLNAȘ', 'Căpălnaș'), `uat_siruta` = 10006, `uat_name` = IF(@upper, 'BIRCHIȘ', 'Birchiș') WHERE `siruta` = 10024;
UPDATE `#__romanian_locations` SET `county_code` = 2, `location_name` = IF(@upper, 'VIRISMORT', 'Virismort'), `uat_siruta` = 10006, `uat_name` = IF(@upper, 'BIRCHIȘ', 'Birchiș') WHERE `siruta` = 10042;
UPDATE `#__romanian_locations` SET `county_code` = 2, `location_name` = IF(@upper, 'COVĂSINȚ', 'Covăsinț'), `uat_siruta` = 10514, `uat_name` = IF(@upper, 'COVĂSINȚ', 'Covăsinț') WHERE `siruta` = 10523;
UPDATE `#__romanian_locations` SET `county_code` = 3, `location_name` = IF(@upper, 'LUNCA GÂRTII', 'Lunca Gârtii'), `uat_siruta` = 18858, `uat_name` = IF(@upper, 'STOENEȘTI', 'Stoenești') WHERE `siruta` = 18894;
UPDATE `#__romanian_locations` SET `county_code` = 7, `location_name` = IF(@upper, 'SARATA-BASARAB', 'Sarata-Basarab'), `uat_siruta` = 37618, `uat_name` = IF(@upper, 'HĂNEȘTI', 'Hănești') WHERE `siruta` = 37654;
UPDATE `#__romanian_locations` SET `county_code` = 7, `location_name` = IF(@upper, 'SARATA', 'Sarata'), `uat_siruta` = 38241, `uat_name` = IF(@upper, 'MIHĂLĂȘENI', 'Mihălășeni') WHERE `siruta` = 38303;
UPDATE `#__romanian_locations` SET `county_code` = 8, `location_name` = IF(@upper, 'COMANA DE JOS', 'Comana de Jos'), `uat_siruta` = 40857, `uat_name` = IF(@upper, 'COMANA', 'Comana') WHERE `siruta` = 40866;
UPDATE `#__romanian_locations` SET `county_code` = 8, `location_name` = IF(@upper, 'COMANA DE SUS', 'Comana de Sus'), `uat_siruta` = 40857, `uat_name` = IF(@upper, 'COMANA', 'Comana') WHERE `siruta` = 40875;
UPDATE `#__romanian_locations` SET `county_code` = 8, `location_name` = IF(@upper, 'CRIHALMA', 'Crihalma'), `uat_siruta` = 40857, `uat_name` = IF(@upper, 'COMANA', 'Comana') WHERE `siruta` = 40884;
UPDATE `#__romanian_locations` SET `county_code` = 8, `location_name` = IF(@upper, 'TICUȘU NOU', 'Ticușu Nou'), `uat_siruta` = 40857, `uat_name` = IF(@upper, 'COMANA', 'Comana') WHERE `siruta` = 40893;
UPDATE `#__romanian_locations` SET `county_code` = 8, `location_name` = IF(@upper, 'LUNCA CALNICULUI', 'Lunca Calnicului'), `uat_siruta` = 41667, `uat_name` = IF(@upper, 'PREJMER', 'Prejmer') WHERE `siruta` = 41685;
UPDATE `#__romanian_locations` SET `county_code` = 8, `location_name` = IF(@upper, 'BĂRCUT', 'Bărcut'), `uat_siruta` = 41943, `uat_name` = IF(@upper, 'ȘOARȘ', 'Șoarș') WHERE `siruta` = 41961;
UPDATE `#__romanian_locations` SET `county_code` = 10, `location_name` = IF(@upper, 'CĂLDĂRUȘEANCA', 'Căldărușeanca'), `uat_siruta` = 46867, `uat_name` = IF(@upper, 'GLODEANU SĂRAT', 'Glodeanu Sărat') WHERE `siruta` = 46885;
UPDATE `#__romanian_locations` SET `county_code` = 13, `location_name` = IF(@upper, 'SINOIE', 'Sinoie'), `uat_siruta` = 62253, `uat_name` = IF(@upper, 'MIHAI VITEAZU', 'Mihai Viteazu') WHERE `siruta` = 62271;
UPDATE `#__romanian_locations` SET `county_code` = 19, `location_name` = IF(@upper, 'CASINU NOU', 'Casinu Nou'), `uat_siruta` = 85289, `uat_name` = IF(@upper, 'PLĂIEȘII DE JOS', 'Plăieșii de Jos') WHERE `siruta` = 85305;
UPDATE `#__romanian_locations` SET `county_code` = 26, `location_name` = IF(@upper, 'DELENII', 'Delenii'), `uat_siruta` = 115575, `uat_name` = IF(@upper, 'BĂGACIU', 'Băgaciu') WHERE `siruta` = 115593;
UPDATE `#__romanian_locations` SET `county_code` = 27, `location_name` = IF(@upper, 'VARATEC', 'Varatec'), `uat_siruta` = 121108, `uat_name` = IF(@upper, 'AGAPIA', 'Agapia') WHERE `siruta` = 121144;
UPDATE `#__romanian_locations` SET `county_code` = 31, `location_name` = IF(@upper, 'RĂSTOLȚU-DEȘERT', 'Răstolțu-Deșert'), `uat_siruta` = 139937, `uat_name` = IF(@upper, 'AGRIJ', 'Agrij') WHERE `siruta` = 139964;
UPDATE `#__romanian_locations` SET `county_code` = 35, `location_name` = IF(@upper, 'CHARLOTENBURG', 'Charlotenburg'), `uat_siruta` = 156035, `uat_name` = IF(@upper, 'BOGDA', 'Bogda') WHERE `siruta` = 156071;
UPDATE `#__romanian_locations` SET `county_code` = 35, `location_name` = IF(@upper, 'DRĂGSINEȘTI', 'Drăgsinești'), `uat_siruta` = 156927, `uat_name` = IF(@upper, 'FÂRDEA', 'Fârdea') WHERE `siruta` = 156945;
COMMIT;
