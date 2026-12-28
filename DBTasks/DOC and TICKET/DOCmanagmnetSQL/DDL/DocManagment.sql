CREATE DATABASE DocumentManagementSystem;

USE DocumentManagementSystem;

CREATE TABLE ROLEE (
    role_id     INT           IDENTITY (1, 1) PRIMARY KEY,
    role_name   VARCHAR (50)  NOT NULL CONSTRAINT uq_role_name UNIQUE,
    description VARCHAR (255) NULL,
    created_at  DATETIME      DEFAULT GETDATE() NOT NULL
);

CREATE TABLE DEPARTMENT (
    department_id   INT           IDENTITY (1, 1) PRIMARY KEY,
    department_name VARCHAR (100) NOT NULL CONSTRAINT uq_department_name UNIQUE,
    location        VARCHAR (100) NOT NULL,
    created_at      DATETIME      DEFAULT GETDATE() NOT NULL
);

CREATE TABLE USERR (
    userID        INT           IDENTITY (1, 1) PRIMARY KEY,
    role_id       INT           NOT NULL,
    department_id INT           NOT NULL,
    first_name    VARCHAR (50)  NOT NULL,
    last_name     VARCHAR (50)  NOT NULL,
    email         VARCHAR (100) NOT NULL CONSTRAINT uq_user_email UNIQUE,
    password_hash VARCHAR (255) NOT NULL,
    is_active     BIT           DEFAULT 1 NOT NULL,
    created_at    DATETIME      DEFAULT GETDATE() NOT NULL,
    FOREIGN KEY (role_id) REFERENCES ROLEE (role_id) ON DELETE NO ACTION ON UPDATE NO ACTION,
    FOREIGN KEY (department_id) REFERENCES DEPARTMENT (department_id) ON DELETE NO ACTION ON UPDATE NO ACTION
);

CREATE TABLE USER_GROUP (
    group_id      INT           IDENTITY (1, 1) PRIMARY KEY,
    group_name    VARCHAR (100) NOT NULL CONSTRAINT uq_group_name UNIQUE,
    department_id INT           NOT NULL,
    description   VARCHAR (255) NULL,
    created_at    DATETIME      DEFAULT GETDATE() NOT NULL,
    FOREIGN KEY (department_id) REFERENCES DEPARTMENT (department_id) ON DELETE NO ACTION ON UPDATE NO ACTION
);

CREATE TABLE GROUP_MEMBER (
    group_member_id INT          IDENTITY (1, 1) PRIMARY KEY,
    group_id        INT          NOT NULL,
    userID          INT          NOT NULL,
    group_role      VARCHAR (50) DEFAULT 'Member' NOT NULL,
    joined_at       DATE         DEFAULT GETDATE() NOT NULL,
    is_active       BIT          DEFAULT 1 NOT NULL,
    FOREIGN KEY (group_id) REFERENCES USER_GROUP (group_id) ON DELETE CASCADE ON UPDATE NO ACTION,
    FOREIGN KEY (userID) REFERENCES USERR (userID) ON DELETE CASCADE ON UPDATE NO ACTION,
    CONSTRAINT uq_group_member_pair UNIQUE (group_id, userID),
    CONSTRAINT ck_group_member_role CHECK (group_role IN (
        'Owner',
        'Admin',
        'Editor',
        'Member'
    ))
);

CREATE TABLE FOLDER (
    folder_id        INT           IDENTITY (1, 1) PRIMARY KEY,
    department_id    INT           NOT NULL,
    parent_folder_id INT           NULL,
    created_by       INT           NOT NULL,
    folder_name      VARCHAR (150) NOT NULL,
    folder_path      VARCHAR (500) NOT NULL,
    is_public        BIT           DEFAULT 0 NOT NULL,
    created_at       DATETIME      DEFAULT GETDATE() NOT NULL,
    updated_at       DATETIME      DEFAULT GETDATE() NOT NULL,
    FOREIGN KEY (department_id) REFERENCES DEPARTMENT (department_id) ON DELETE NO ACTION ON UPDATE NO ACTION,
    FOREIGN KEY (parent_folder_id) REFERENCES FOLDER (folder_id) ON DELETE NO ACTION ON UPDATE NO ACTION,
    FOREIGN KEY (created_by) REFERENCES USERR (userID) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT uq_folder_parent_name UNIQUE (parent_folder_id, folder_name)
);

CREATE TABLE DOCUMENT (
    document_id        INT           IDENTITY (1, 1) PRIMARY KEY,
    folder_id          INT           NOT NULL,
    created_by         INT           NOT NULL,
    title              VARCHAR (200) NOT NULL,
    description        VARCHAR (MAX) NULL,
    status             VARCHAR (30)  DEFAULT 'Draft' NOT NULL,
    current_version_no INT           DEFAULT 1 NOT NULL,
    created_at         DATETIME      DEFAULT GETDATE() NOT NULL,
    updated_at         DATETIME      DEFAULT GETDATE() NOT NULL,
    FOREIGN KEY (folder_id) REFERENCES FOLDER (folder_id) ON DELETE NO ACTION ON UPDATE NO ACTION,
    FOREIGN KEY (created_by) REFERENCES USERR (userID) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT ck_document_status CHECK (status IN (
        'Draft',
        'Review',
        'Published',
        'Archived'
    )),
    CONSTRAINT ck_document_version_no CHECK (current_version_no >= 1)
);

CREATE TABLE DOCUMENT_VERSION (
    version_id      INT           IDENTITY (1, 1) PRIMARY KEY,
    document_id     INT           NOT NULL,
    uploaded_by     INT           NOT NULL,
    version_number  INT           NOT NULL,
    file_name       VARCHAR (255) NOT NULL,
    file_path       VARCHAR (500) NOT NULL,
    file_type       VARCHAR (50)  NOT NULL,
    file_size_bytes BIGINT        NOT NULL,
    checksum        VARCHAR (64)  NOT NULL,
    change_note     VARCHAR (MAX) NULL,
    created_at      DATETIME      DEFAULT GETDATE() NOT NULL,
    FOREIGN KEY (document_id) REFERENCES DOCUMENT (document_id) ON DELETE CASCADE ON UPDATE NO ACTION,
    FOREIGN KEY (uploaded_by) REFERENCES USERR (userID) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT uq_document_version UNIQUE (document_id, version_number),
    CONSTRAINT ck_document_version_number CHECK (version_number >= 1),
    CONSTRAINT ck_document_version_size CHECK (file_size_bytes >= 0)
);

CREATE TABLE DOCUMENT_SHARE (
    share_id         INT          IDENTITY (1, 1) PRIMARY KEY,
    document_id      INT          NOT NULL,
    userID           INT          NOT NULL,
    permission_level VARCHAR (20) DEFAULT 'Read' NOT NULL,
    shared_by        INT          NOT NULL,
    shared_at        DATETIME     DEFAULT GETDATE() NOT NULL,
    expires_at       DATETIME     NULL,
    is_active        BIT          DEFAULT 1 NOT NULL,
    FOREIGN KEY (document_id) REFERENCES DOCUMENT (document_id) ON DELETE CASCADE ON UPDATE NO ACTION,
    FOREIGN KEY (userID) REFERENCES USERR (userID) ON DELETE CASCADE ON UPDATE NO ACTION,
    FOREIGN KEY (shared_by) REFERENCES USERR (userID) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT uq_document_share_pair UNIQUE (document_id, userID),
    CONSTRAINT ck_document_share_permission CHECK (permission_level IN (
        'Read',
        'Comment',
        'Edit',
        'Owner'
    ))
);

CREATE TABLE DOCUMENT_LOCK (
    lock_id     INT           IDENTITY (1, 1) PRIMARY KEY,
    document_id INT           NOT NULL CONSTRAINT uq_document_lock_document UNIQUE,
    locked_by   INT           NOT NULL,
    locked_at   DATETIME      DEFAULT GETDATE() NOT NULL,
    expires_at  DATETIME      NULL,
    reason      VARCHAR (255) NULL,
    FOREIGN KEY (document_id) REFERENCES DOCUMENT (document_id) ON DELETE CASCADE ON UPDATE NO ACTION,
    FOREIGN KEY (locked_by) REFERENCES USERR (userID) ON DELETE NO ACTION ON UPDATE NO ACTION
);