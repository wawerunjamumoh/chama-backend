CREATE TABLE `Users` (
  `userId` bigint PRIMARY KEY AUTO_INCREMENT,
  `fullName` varchar(150) NOT NULL,
  `email` varchar(255) UNIQUE,
  `phoneNumber` varchar(30) UNIQUE NOT NULL,
  `passwordHash` varchar(255) NOT NULL,
  `accountStatus` varchar(20) NOT NULL DEFAULT 'ACTIVE' COMMENT 'ACTIVE, SUSPENDED, DEACTIVATED',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
);

CREATE TABLE `Chamas` (
  `chamaId` bigint PRIMARY KEY AUTO_INCREMENT,
  `chamaName` varchar(150) NOT NULL,
  `description` text,
  `purpose` varchar(255),
  `operatingModel` varchar(30) NOT NULL COMMENT 'MERRY_GO_ROUND, TABLE_BANKING, HYBRID, MEETING_DAY_PAYOUT, OTHER',
  `legalDocumentUrl` varchar(500),
  `registrationDate` date,
  `status` varchar(20) NOT NULL DEFAULT 'ACTIVE',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
);

CREATE TABLE `Memberships` (
  `membershipId` bigint PRIMARY KEY AUTO_INCREMENT,
  `userId` bigint NOT NULL,
  `chamaId` bigint NOT NULL,
  `role` varchar(30) NOT NULL DEFAULT 'MEMBER' COMMENT 'CHAIRPERSON, TREASURER, SECRETARY, PREFECT, MEMBER',
  `joinedAt` date NOT NULL,
  `membershipStatus` varchar(20) NOT NULL DEFAULT 'ACTIVE',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
);

CREATE TABLE `ParticipationNames` (
  `participationNameId` bigint PRIMARY KEY AUTO_INCREMENT,
  `membershipId` bigint NOT NULL,
  `nameLabel` varchar(100) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'ACTIVE',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
);

CREATE TABLE `ChamaCycles` (
  `cycleId` bigint PRIMARY KEY AUTO_INCREMENT,
  `chamaId` bigint NOT NULL,
  `cycleNumber` int NOT NULL,
  `contributionAmount` decimal(12,2) NOT NULL,
  `contributionFrequency` varchar(20) NOT NULL COMMENT 'WEEKLY, BIWEEKLY, MONTHLY, MEETING_BASED, OTHER',
  `startDate` date NOT NULL,
  `endDate` date,
  `status` varchar(20) NOT NULL DEFAULT 'PLANNED'
);

CREATE TABLE `ContributionObligations` (
  `obligationId` bigint PRIMARY KEY AUTO_INCREMENT,
  `participationNameId` bigint NOT NULL,
  `cycleId` bigint NOT NULL,
  `amountDue` decimal(12,2) NOT NULL,
  `dueDate` date NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'PENDING' COMMENT 'PENDING, PARTIALLY_PAID, FULLY_PAID, CANCELLED',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
);

CREATE TABLE `Payments` (
  `paymentId` bigint PRIMARY KEY AUTO_INCREMENT,
  `chamaId` bigint NOT NULL,
  `payerMembershipId` bigint NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `paymentMethod` varchar(20) NOT NULL COMMENT 'MPESA, CASH, BANK, OTHER',
  `paymentReference` varchar(150),
  `paymentDate` datetime NOT NULL,
  `recordedBy` bigint NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'PENDING' COMMENT 'PENDING, CONFIRMED, REJECTED, REVERSED',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
);

CREATE TABLE `Fines` (
  `fineId` bigint PRIMARY KEY AUTO_INCREMENT,
  `chamaId` bigint NOT NULL,
  `membershipId` bigint NOT NULL,
  `cycleId` bigint,
  `fineCategory` varchar(100) NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `reason` text NOT NULL,
  `dateIssued` date NOT NULL,
  `dueDate` date,
  `status` varchar(20) NOT NULL DEFAULT 'PENDING' COMMENT 'PENDING, PARTIALLY_PAID, PAID, WAIVED',
  `issuedBy` bigint NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
);

CREATE TABLE `PaymentAllocations` (
  `allocationId` bigint PRIMARY KEY AUTO_INCREMENT,
  `paymentId` bigint NOT NULL,
  `obligationId` bigint,
  `fineId` bigint,
  `allocatedAmount` decimal(12,2) NOT NULL,
  `allocatedAt` datetime NOT NULL,
  `allocatedBy` bigint NOT NULL,
  `allocationStatus` varchar(20) NOT NULL DEFAULT 'ACTIVE'
);

CREATE TABLE `Payouts` (
  `payoutId` bigint PRIMARY KEY AUTO_INCREMENT,
  `chamaId` bigint NOT NULL,
  `cycleId` bigint NOT NULL,
  `participationNameId` bigint NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `payoutDate` datetime,
  `paymentReference` varchar(150),
  `status` varchar(20) NOT NULL DEFAULT 'PENDING' COMMENT 'PENDING, APPROVED, PAID, CANCELLED',
  `recordedBy` bigint NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
);

CREATE TABLE `KuraDraws` (
  `kuraDrawId` bigint PRIMARY KEY AUTO_INCREMENT,
  `cycleId` bigint NOT NULL,
  `drawDate` datetime NOT NULL,
  `conductedBy` bigint NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'DRAFT' COMMENT 'DRAFT, CONFIRMED, CANCELLED',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
);

CREATE TABLE `KuraDrawPositions` (
  `positionId` bigint PRIMARY KEY AUTO_INCREMENT,
  `kuraDrawId` bigint NOT NULL,
  `participationNameId` bigint NOT NULL,
  `payoutPosition` int NOT NULL,
  `createdAt` datetime NOT NULL
);

CREATE TABLE `Funds` (
  `fundId` bigint PRIMARY KEY AUTO_INCREMENT,
  `chamaId` bigint NOT NULL,
  `fundName` varchar(120) NOT NULL,
  `description` text,
  `fundType` varchar(20) NOT NULL DEFAULT 'OTHER' COMMENT 'GENERAL, WELFARE, INVESTMENT, BORROWABLE, OTHER',
  `status` varchar(20) NOT NULL DEFAULT 'ACTIVE',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
);

CREATE TABLE `Loans` (
  `loanId` bigint PRIMARY KEY AUTO_INCREMENT,
  `chamaId` bigint NOT NULL,
  `cycleId` bigint,
  `membershipId` bigint NOT NULL,
  `fundId` bigint NOT NULL,
  `principalAmount` decimal(12,2) NOT NULL,
  `interestRate` decimal(7,4) NOT NULL DEFAULT 0,
  `interestType` varchar(20) NOT NULL COMMENT 'FIXED_AMOUNT, PERCENTAGE',
  `interestAmount` decimal(12,2) NOT NULL DEFAULT 0,
  `redeemingFee` decimal(12,2) NOT NULL DEFAULT 0,
  `redeemingFeeTreatment` varchar(30) NOT NULL DEFAULT 'ADDED_TO_REPAYMENT',
  `amountDisbursed` decimal(12,2) NOT NULL,
  `totalAmountDue` decimal(12,2) NOT NULL,
  `issueDate` date NOT NULL,
  `dueDate` date NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'PENDING',
  `approvedBy` bigint,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
);

CREATE TABLE `Repayments` (
  `repaymentId` bigint PRIMARY KEY AUTO_INCREMENT,
  `loanId` bigint NOT NULL,
  `payerMembershipId` bigint NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `paymentDate` datetime NOT NULL,
  `paymentMethod` varchar(20) NOT NULL COMMENT 'MPESA, CASH, BANK, OTHER',
  `paymentReference` varchar(150),
  `recordedBy` bigint NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'PENDING',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
);

CREATE TABLE `FundTransactions` (
  `fundTransactionId` bigint PRIMARY KEY AUTO_INCREMENT,
  `fundId` bigint NOT NULL,
  `transactionType` varchar(20) NOT NULL COMMENT 'DEPOSIT, WITHDRAWAL, TRANSFER_IN, TRANSFER_OUT',
  `amount` decimal(12,2) NOT NULL,
  `description` varchar(500),
  `transactionDate` datetime NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'PENDING',
  `transferReference` varchar(100),
  `recordedBy` bigint NOT NULL,
  `reference` varchar(150),
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
);

CREATE TABLE `Announcements` (
  `announcementId` bigint PRIMARY KEY AUTO_INCREMENT,
  `chamaId` bigint NOT NULL,
  `title` varchar(200) NOT NULL,
  `message` text NOT NULL,
  `createdBy` bigint NOT NULL,
  `publishedAt` datetime,
  `status` varchar(20) NOT NULL DEFAULT 'DRAFT',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
);

CREATE TABLE `AuditLogs` (
  `auditLogId` bigint PRIMARY KEY AUTO_INCREMENT,
  `chamaId` bigint NOT NULL,
  `userId` bigint NOT NULL,
  `action` varchar(100) NOT NULL,
  `entityType` varchar(100) NOT NULL,
  `entityId` bigint NOT NULL,
  `oldValues` json,
  `newValues` json,
  `ipAddress` varchar(45),
  `createdAt` datetime NOT NULL
);

CREATE TABLE `TransactionReversals` (
  `reversalId` bigint PRIMARY KEY AUTO_INCREMENT,
  `transactionType` varchar(30) NOT NULL COMMENT 'PAYMENT, PAYMENT_ALLOCATION, REPAYMENT, FUND_TRANSACTION',
  `transactionId` bigint NOT NULL,
  `reason` text NOT NULL,
  `reversedBy` bigint NOT NULL,
  `reversedAt` datetime NOT NULL,
  `createdAt` datetime NOT NULL
);

CREATE TABLE `Notifications` (
  `notificationId` bigint PRIMARY KEY AUTO_INCREMENT,
  `chamaId` bigint NOT NULL,
  `recipientMembershipId` bigint NOT NULL,
  `notificationType` varchar(100) NOT NULL,
  `title` varchar(200) NOT NULL,
  `message` text NOT NULL,
  `relatedEntityType` varchar(100),
  `relatedEntityId` bigint,
  `readAt` datetime,
  `createdAt` datetime NOT NULL
);

CREATE TABLE `NotificationPreferences` (
  `preferenceId` bigint PRIMARY KEY AUTO_INCREMENT,
  `membershipId` bigint NOT NULL,
  `channel` varchar(20) NOT NULL COMMENT 'IN_APP, SMS, EMAIL, PUSH',
  `isEnabled` boolean NOT NULL DEFAULT true,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
);

CREATE TABLE `NotificationDeliveries` (
  `deliveryId` bigint PRIMARY KEY AUTO_INCREMENT,
  `notificationId` bigint NOT NULL,
  `channel` varchar(20) NOT NULL COMMENT 'IN_APP, SMS, EMAIL, PUSH',
  `deliveryStatus` varchar(20) NOT NULL DEFAULT 'PENDING',
  `provider` varchar(100),
  `providerReference` varchar(150),
  `attemptCount` int NOT NULL DEFAULT 0,
  `lastAttemptAt` datetime,
  `deliveredAt` datetime,
  `failureReason` text,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
);

CREATE TABLE `OutboxEvents` (
  `outboxEventId` bigint PRIMARY KEY AUTO_INCREMENT,
  `eventType` varchar(150) NOT NULL,
  `aggregateType` varchar(100) NOT NULL,
  `aggregateId` bigint NOT NULL,
  `eventPayload` json NOT NULL,
  `eventStatus` varchar(20) NOT NULL DEFAULT 'PENDING',
  `occurredAt` datetime NOT NULL,
  `publishedAt` datetime,
  `attemptCount` int NOT NULL DEFAULT 0,
  `lastError` text
);

CREATE UNIQUE INDEX `Memberships_index_0` ON `Memberships` (`userId`, `chamaId`);

CREATE UNIQUE INDEX `ChamaCycles_index_1` ON `ChamaCycles` (`chamaId`, `cycleNumber`);

CREATE UNIQUE INDEX `ContributionObligations_index_2` ON `ContributionObligations` (`participationNameId`, `cycleId`, `dueDate`);

CREATE UNIQUE INDEX `Payments_index_3` ON `Payments` (`paymentMethod`, `paymentReference`);

CREATE INDEX `Payments_index_4` ON `Payments` (`chamaId`, `paymentDate`);

CREATE UNIQUE INDEX `KuraDrawPositions_index_5` ON `KuraDrawPositions` (`kuraDrawId`, `participationNameId`);

CREATE UNIQUE INDEX `KuraDrawPositions_index_6` ON `KuraDrawPositions` (`kuraDrawId`, `payoutPosition`);

CREATE UNIQUE INDEX `Funds_index_7` ON `Funds` (`chamaId`, `fundName`);

CREATE INDEX `AuditLogs_index_8` ON `AuditLogs` (`entityType`, `entityId`);

CREATE INDEX `AuditLogs_index_9` ON `AuditLogs` (`chamaId`, `createdAt`);

CREATE UNIQUE INDEX `TransactionReversals_index_10` ON `TransactionReversals` (`transactionType`, `transactionId`);

CREATE INDEX `Notifications_index_11` ON `Notifications` (`recipientMembershipId`, `readAt`);

CREATE UNIQUE INDEX `NotificationPreferences_index_12` ON `NotificationPreferences` (`membershipId`, `channel`);

CREATE INDEX `NotificationDeliveries_index_13` ON `NotificationDeliveries` (`deliveryStatus`, `createdAt`);

CREATE INDEX `OutboxEvents_index_14` ON `OutboxEvents` (`eventStatus`, `occurredAt`);

ALTER TABLE `PaymentAllocations` COMMENT = 'Exactly one of obligationId or fineId must be provided.';

ALTER TABLE `TransactionReversals` COMMENT = 'transactionId is polymorphic and refers to a record in the table specified by transactionType.';

ALTER TABLE `OutboxEvents` COMMENT = 'Stores events for asynchronous publishing to BullMQ. It is not a financial transaction table.';

ALTER TABLE `Memberships` ADD FOREIGN KEY (`userId`) REFERENCES `Users` (`userId`);

ALTER TABLE `Memberships` ADD FOREIGN KEY (`chamaId`) REFERENCES `Chamas` (`chamaId`);

ALTER TABLE `ParticipationNames` ADD FOREIGN KEY (`membershipId`) REFERENCES `Memberships` (`membershipId`);

ALTER TABLE `ChamaCycles` ADD FOREIGN KEY (`chamaId`) REFERENCES `Chamas` (`chamaId`);

ALTER TABLE `ContributionObligations` ADD FOREIGN KEY (`participationNameId`) REFERENCES `ParticipationNames` (`participationNameId`);

ALTER TABLE `ContributionObligations` ADD FOREIGN KEY (`cycleId`) REFERENCES `ChamaCycles` (`cycleId`);

ALTER TABLE `Payments` ADD FOREIGN KEY (`chamaId`) REFERENCES `Chamas` (`chamaId`);

ALTER TABLE `Payments` ADD FOREIGN KEY (`payerMembershipId`) REFERENCES `Memberships` (`membershipId`);

ALTER TABLE `Payments` ADD FOREIGN KEY (`recordedBy`) REFERENCES `Users` (`userId`);

ALTER TABLE `Fines` ADD FOREIGN KEY (`chamaId`) REFERENCES `Chamas` (`chamaId`);

ALTER TABLE `Fines` ADD FOREIGN KEY (`membershipId`) REFERENCES `Memberships` (`membershipId`);

ALTER TABLE `Fines` ADD FOREIGN KEY (`cycleId`) REFERENCES `ChamaCycles` (`cycleId`);

ALTER TABLE `Fines` ADD FOREIGN KEY (`issuedBy`) REFERENCES `Users` (`userId`);

ALTER TABLE `PaymentAllocations` ADD FOREIGN KEY (`paymentId`) REFERENCES `Payments` (`paymentId`);

ALTER TABLE `PaymentAllocations` ADD FOREIGN KEY (`obligationId`) REFERENCES `ContributionObligations` (`obligationId`);

ALTER TABLE `PaymentAllocations` ADD FOREIGN KEY (`fineId`) REFERENCES `Fines` (`fineId`);

ALTER TABLE `PaymentAllocations` ADD FOREIGN KEY (`allocatedBy`) REFERENCES `Users` (`userId`);

ALTER TABLE `Payouts` ADD FOREIGN KEY (`chamaId`) REFERENCES `Chamas` (`chamaId`);

ALTER TABLE `Payouts` ADD FOREIGN KEY (`cycleId`) REFERENCES `ChamaCycles` (`cycleId`);

ALTER TABLE `Payouts` ADD FOREIGN KEY (`participationNameId`) REFERENCES `ParticipationNames` (`participationNameId`);

ALTER TABLE `Payouts` ADD FOREIGN KEY (`recordedBy`) REFERENCES `Users` (`userId`);

ALTER TABLE `KuraDraws` ADD FOREIGN KEY (`cycleId`) REFERENCES `ChamaCycles` (`cycleId`);

ALTER TABLE `KuraDraws` ADD FOREIGN KEY (`conductedBy`) REFERENCES `Users` (`userId`);

ALTER TABLE `KuraDrawPositions` ADD FOREIGN KEY (`kuraDrawId`) REFERENCES `KuraDraws` (`kuraDrawId`);

ALTER TABLE `KuraDrawPositions` ADD FOREIGN KEY (`participationNameId`) REFERENCES `ParticipationNames` (`participationNameId`);

ALTER TABLE `Funds` ADD FOREIGN KEY (`chamaId`) REFERENCES `Chamas` (`chamaId`);

ALTER TABLE `Loans` ADD FOREIGN KEY (`chamaId`) REFERENCES `Chamas` (`chamaId`);

ALTER TABLE `Loans` ADD FOREIGN KEY (`cycleId`) REFERENCES `ChamaCycles` (`cycleId`);

ALTER TABLE `Loans` ADD FOREIGN KEY (`membershipId`) REFERENCES `Memberships` (`membershipId`);

ALTER TABLE `Loans` ADD FOREIGN KEY (`fundId`) REFERENCES `Funds` (`fundId`);

ALTER TABLE `Loans` ADD FOREIGN KEY (`approvedBy`) REFERENCES `Users` (`userId`);

ALTER TABLE `Repayments` ADD FOREIGN KEY (`loanId`) REFERENCES `Loans` (`loanId`);

ALTER TABLE `Repayments` ADD FOREIGN KEY (`payerMembershipId`) REFERENCES `Memberships` (`membershipId`);

ALTER TABLE `Repayments` ADD FOREIGN KEY (`recordedBy`) REFERENCES `Users` (`userId`);

ALTER TABLE `FundTransactions` ADD FOREIGN KEY (`fundId`) REFERENCES `Funds` (`fundId`);

ALTER TABLE `FundTransactions` ADD FOREIGN KEY (`recordedBy`) REFERENCES `Users` (`userId`);

ALTER TABLE `Announcements` ADD FOREIGN KEY (`chamaId`) REFERENCES `Chamas` (`chamaId`);

ALTER TABLE `Announcements` ADD FOREIGN KEY (`createdBy`) REFERENCES `Users` (`userId`);

ALTER TABLE `AuditLogs` ADD FOREIGN KEY (`chamaId`) REFERENCES `Chamas` (`chamaId`);

ALTER TABLE `AuditLogs` ADD FOREIGN KEY (`userId`) REFERENCES `Users` (`userId`);

ALTER TABLE `TransactionReversals` ADD FOREIGN KEY (`reversedBy`) REFERENCES `Users` (`userId`);

ALTER TABLE `Notifications` ADD FOREIGN KEY (`chamaId`) REFERENCES `Chamas` (`chamaId`);

ALTER TABLE `Notifications` ADD FOREIGN KEY (`recipientMembershipId`) REFERENCES `Memberships` (`membershipId`);

ALTER TABLE `NotificationPreferences` ADD FOREIGN KEY (`membershipId`) REFERENCES `Memberships` (`membershipId`);

ALTER TABLE `NotificationDeliveries` ADD FOREIGN KEY (`notificationId`) REFERENCES `Notifications` (`notificationId`);
