CREATE DATABASE SupportTicketSystem;

USE SupportTicketSystem;

CREATE TABLE role (
    role_id     INT           IDENTITY (1, 1) PRIMARY KEY,
    role_name   VARCHAR (50)  NOT NULL CONSTRAINT uq_role_role_name UNIQUE,
    description VARCHAR (255) NULL,
    created_at  DATETIME      DEFAULT GETDATE() NOT NULL
);

CREATE TABLE userr (
    userID        INT           IDENTITY (1, 1) PRIMARY KEY,
    role_id       INT           NOT NULL,
    first_name    VARCHAR (50)  NOT NULL,
    last_name     VARCHAR (50)  NOT NULL,
    email         VARCHAR (100) NOT NULL CONSTRAINT uq_user_email UNIQUE,
    password_hash VARCHAR (255) NOT NULL,
    phone         VARCHAR (20)  NULL,
    is_active     BIT           DEFAULT 1 NOT NULL,
    created_at    DATETIME      DEFAULT GETDATE() NOT NULL,
    FOREIGN KEY (role_id) REFERENCES role (role_id) ON DELETE NO ACTION ON UPDATE NO ACTION
);

CREATE TABLE customer_profile (
    profile_id         INT           IDENTITY (1, 1) PRIMARY KEY,
    userID             INT           NOT NULL CONSTRAINT uq_customer_profile_user_id UNIQUE,
    company_name       VARCHAR (150) NOT NULL,
    country            VARCHAR (80)  NOT NULL,
    preferred_language VARCHAR (30)  DEFAULT 'en' NOT NULL,
    created_at         DATETIME      DEFAULT GETDATE() NOT NULL,
    FOREIGN KEY (userID) REFERENCES userr (userID) ON DELETE NO ACTION ON UPDATE NO ACTION
);

CREATE TABLE ticket_category (
    category_id        INT           IDENTITY (1, 1) PRIMARY KEY,
    category_name      VARCHAR (100) NOT NULL CONSTRAINT uq_ticket_category_name UNIQUE,
    description        VARCHAR (255) NULL,
    parent_category_id INT           NULL,
    is_active          BIT           DEFAULT 1 NOT NULL,
    FOREIGN KEY (parent_category_id) REFERENCES ticket_category (category_id) ON DELETE NO ACTION ON UPDATE NO ACTION
);

CREATE TABLE ticket (
    ticket_id     INT           IDENTITY (1, 1) PRIMARY KEY,
    ticket_number VARCHAR (30)  NOT NULL CONSTRAINT uq_ticket_ticket_number UNIQUE,
    requester_id  INT           NOT NULL,
    category_id   INT           NOT NULL,
    subject       VARCHAR (150) NOT NULL,
    description   VARCHAR (MAX) NOT NULL,
    channel       VARCHAR (30)  NOT NULL,
    priority      VARCHAR (20)  NOT NULL,
    status        VARCHAR (30)  DEFAULT 'Open' NOT NULL,
    created_at    DATETIME      DEFAULT GETDATE() NOT NULL,
    updated_at    DATETIME      DEFAULT GETDATE() NOT NULL,
    closed_at     DATETIME      NULL,
    FOREIGN KEY (requester_id) REFERENCES userr (userID) ON DELETE NO ACTION ON UPDATE NO ACTION,
    FOREIGN KEY (category_id)
        REFERENCES ticket_category (category_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT ck_ticket_channel CHECK (channel IN ('Email', 'Portal', 'Phone', 'Chat', 'API')),
    CONSTRAINT ck_ticket_priority CHECK (priority IN ('Low', 'Medium', 'High', 'Urgent')),
    CONSTRAINT ck_ticket_status CHECK (status IN ('Open', 'In Progress', 'Pending', 'Resolved', 'Closed'))
);

CREATE TABLE ticket_assignment (
    assignment_id  INT          IDENTITY (1, 1) PRIMARY KEY,
    ticket_id      INT          NOT NULL,
    agent_id       INT          NOT NULL,
    assigned_by    INT          NOT NULL,
    assigned_at    DATETIME     DEFAULT GETDATE() NOT NULL,
    responsibility VARCHAR (50) NOT NULL,
    is_active      BIT          DEFAULT 1 NOT NULL,
    FOREIGN KEY (ticket_id) REFERENCES ticket (ticket_id) ON DELETE NO ACTION ON UPDATE NO ACTION,
    FOREIGN KEY (agent_id) REFERENCES userr (userID) ON DELETE NO ACTION ON UPDATE NO ACTION,
    FOREIGN KEY (assigned_by) REFERENCES userr (userID) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT uq_ticket_assignment_pair UNIQUE (ticket_id, agent_id)
);

CREATE TABLE tag (
    tag_id      INT           IDENTITY (1, 1) PRIMARY KEY,
    tag_name    VARCHAR (50)  NOT NULL CONSTRAINT uq_tag_tag_name UNIQUE,
    description VARCHAR (255) NULL,
    created_at  DATETIME      DEFAULT GETDATE() NOT NULL
);

CREATE TABLE ticket_tag (
    ticket_tag_id INT      IDENTITY (1, 1) PRIMARY KEY,
    ticket_id     INT      NOT NULL,
    tag_id        INT      NOT NULL,
    tagged_by     INT      NOT NULL,
    tagged_at     DATETIME DEFAULT GETDATE() NOT NULL,
    FOREIGN KEY (ticket_id) REFERENCES ticket (ticket_id)ON DELETE NO ACTION ON UPDATE NO ACTION,
    FOREIGN KEY (tag_id) REFERENCES tag (tag_id) ON DELETE NO ACTION ON UPDATE NO ACTION,
    FOREIGN KEY (tagged_by) REFERENCES userr (userID) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT uq_ticket_tag_pair UNIQUE (ticket_id, tag_id)
);

CREATE TABLE ticket_message (
    message_id   INT           IDENTITY (1, 1) PRIMARY KEY,
    ticket_id    INT           NOT NULL,
    author_id    INT           NOT NULL,
    message_body VARCHAR (MAX) NOT NULL,
    is_internal  BIT           DEFAULT 0 NOT NULL,
    created_at   DATETIME      DEFAULT GETDATE() NOT NULL,
    updated_at   DATETIME      DEFAULT GETDATE() NOT NULL,
    FOREIGN KEY (ticket_id) REFERENCES ticket (ticket_id) ON DELETE NO ACTION ON UPDATE NO ACTION,
    FOREIGN KEY (author_id) REFERENCES userr (userID) ON DELETE NO ACTION ON UPDATE NO ACTION
);

CREATE TABLE ticket_attachment (
    attachment_id   INT           IDENTITY (1, 1) PRIMARY KEY,
    message_id      INT           NOT NULL,
    uploaded_by     INT           NOT NULL,
    file_name       VARCHAR (255) NOT NULL,
    file_path       VARCHAR (500) NOT NULL,
    file_type       VARCHAR (50)  NOT NULL,
    file_size_bytes BIGINT        NOT NULL,
    uploaded_at     DATETIME      DEFAULT GETDATE() NOT NULL,
     FOREIGN KEY (message_id) REFERENCES ticket_message (message_id) ON DELETE NO ACTION ON UPDATE NO ACTION,
     FOREIGN KEY (uploaded_by) REFERENCES userr (userID) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT ck_ticket_attachment_size CHECK (file_size_bytes >= 0)
);