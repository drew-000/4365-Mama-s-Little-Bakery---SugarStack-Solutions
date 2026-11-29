-- =====================================================================
-- Group 3 - Andrew Amadasu: constraint tightening for owned tables
-- PROMOTION, DISCOUNT, EVENT, CATERING, INVOICE, PRODUCT_PROMOTION
-- Safe on current data: no NULLs or rule violations exist in these columns.
-- Run once in MySQL Workbench against `4365project`.
-- =====================================================================
USE mamas_little_bakery;

-- DISCOUNT: every discount needs a name, a type and a positive value
ALTER TABLE DISCOUNT
  MODIFY DISCOUNT_NAME  VARCHAR(100)  NOT NULL,
  MODIFY DISCOUNT_TYPE  VARCHAR(100)  NOT NULL,
  MODIFY DISCOUNT_VALUE DECIMAL(6,2)  NOT NULL,
  ADD CONSTRAINT CK_DISCOUNT_TYPE  CHECK (DISCOUNT_TYPE IN ('Percentage','Fixed Amount')),
  ADD CONSTRAINT CK_DISCOUNT_VALUE CHECK (DISCOUNT_VALUE > 0);

-- PROMOTION: dates required, end on/after start, exactly one discount
ALTER TABLE PROMOTION
  MODIFY PROMO_NAME  VARCHAR(50) NOT NULL,
  MODIFY PROMO_START DATE        NOT NULL,
  MODIFY PROMO_END   DATE        NOT NULL,
  MODIFY DISCOUNT_ID INT         NOT NULL,
  ADD CONSTRAINT CK_PROMO_DATES CHECK (PROMO_END >= PROMO_START);

-- EVENT: name, type and date required
ALTER TABLE EVENT
  MODIFY EVENT_NAME VARCHAR(100) NOT NULL,
  MODIFY EVENT_TYPE VARCHAR(20)  NOT NULL,
  MODIFY EVENT_DATE DATE         NOT NULL;

-- CATERING: dates, head count and status required; service after order
ALTER TABLE CATERING
  MODIFY ORDER_DATE   DATE        NOT NULL,
  MODIFY SERVICE_DATE DATE        NOT NULL,
  MODIFY HEAD_COUNT   INT         NOT NULL,
  MODIFY STATUS       VARCHAR(20) NOT NULL DEFAULT 'Scheduled',
  ADD CONSTRAINT CK_CATERING_HEADCOUNT CHECK (HEAD_COUNT > 0),
  ADD CONSTRAINT CK_CATERING_DATES     CHECK (SERVICE_DATE >= ORDER_DATE),
  ADD CONSTRAINT CK_CATERING_STATUS    CHECK (STATUS IN ('Scheduled','Completed','Cancelled'));

-- INVOICE: amounts/dates required; each invoice bills EITHER a catering
-- order (customer invoice) OR a supplier (supplier invoice), never both.
ALTER TABLE INVOICE
  MODIFY INVOICE_DATE     DATE          NOT NULL,
  MODIFY INVOICE_DUE_DATE DATE          NOT NULL,
  MODIFY INVOICE_TOTAL    DECIMAL(10,2) NOT NULL,
  MODIFY INVOICE_STATUS   VARCHAR(20)   NOT NULL DEFAULT 'Pending',
  ADD CONSTRAINT CK_INVOICE_DUE   CHECK (INVOICE_DUE_DATE >= INVOICE_DATE),
  ADD CONSTRAINT CK_INVOICE_TOTAL CHECK (INVOICE_TOTAL >= 0),
  ADD CONSTRAINT CK_INVOICE_ONE_PARENT
      CHECK ((CATERING_ID IS NULL) <> (SUPPLIER_ID IS NULL));
