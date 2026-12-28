CREATE DATABASE DeskHelp;

USE DeskHelp;

CREATE TABLE ROLEE (
    role_id      INT           IDENTITY (1, 1) PRIMARY KEY,
    role_name    VARCHAR (50)  CONSTRAINT uq_role_name UNIQUE (role_name) NOT NULL,
    descriptionn VARCHAR (255),
    created_at   DATETIME      DEFAULT GETDATE() NOT NULL
);

CREATE TABLE DEPARTMENT (
    department_id   INT           IDENTITY (1, 1) PRIMARY KEY,
    department_name VARCHAR (100) CONSTRAINT uq_department_name UNIQUE (department_name) NOT NULL,
    locationn       VARCHAR (100) NOT NULL,
    created_at      DATETIME      DEFAULT GETDATE() NOT NULL
);

CREATE TABLE USERR (
    userID        INT           IDENTITY (1, 1) PRIMARY KEY,
    role_id       INT           NOT NULL,
    department_id INT           NOT NULL,
    firstName     VARCHAR (50)  NOT NULL,
    lastName      VARCHAR (50)  NOT NULL,
    email         VARCHAR (100) NOT NULL CONSTRAINT uq_email UNIQUE (email),
    password_hash VARCHAR (255) NOT NULL,
    phone         VARCHAR (20)  NOT NULL,
    is_active     BIT           DEFAULT 1 NOT NULL,
    created_at    DATETIME      DEFAULT GETDATE() NOT NULL,
    FOREIGN KEY (role_id) REFERENCES ROLEE (role_id) ON DELETE NO ACTION ON UPDATE NO ACTION,
    FOREIGN KEY (department_id) REFERENCES DEPARTMENT (department_id) ON DELETE NO ACTION ON UPDATE NO ACTION
);

CREATE TABLE TEAM (
    team_id       INT           IDENTITY (1, 1) PRIMARY KEY,
    department_id INT           NOT NULL,
    team_name     VARCHAR (100) CONSTRAINT uq_team_name UNIQUE (team_name) NOT NULL,
    descriptionn  VARCHAR (255),
    created_at    DATETIME      DEFAULT GETDATE() NOT NULL,
    FOREIGN KEY (department_id) REFERENCES DEPARTMENT (department_id) ON DELETE NO ACTION ON UPDATE NO ACTION
);

CREATE TABLE TEAM_MEMBER (
    team_member_id INT          IDENTITY (1, 1) PRIMARY KEY,
    team_id        INT          NOT NULL,
    userID         INT          NOT NULL,
    team_role      VARCHAR (50) DEFAULT 'Member' NOT NULL,
    joined_at      DATE         DEFAULT GETDATE() NOT NULL,
    is_active      BIT          DEFAULT 1 NOT NULL,
    FOREIGN KEY (team_id) REFERENCES TEAM (team_id) ON DELETE CASCADE ON UPDATE NO ACTION,
    FOREIGN KEY (userID) REFERENCES USERR (userID) ON DELETE CASCADE ON UPDATE NO ACTION,
    CONSTRAINT uq_team_member_team_user UNIQUE (team_id, userID),
    CONSTRAINT ck_team_role CHECK (team_role IN (
        'Lead',
        'Senior Technician',
        'Member'
    ))
);

CREATE TABLE ASSET (
    asset_id      INT           IDENTITY (1, 1) PRIMARY KEY,
    asset_tag     VARCHAR (50)  CONSTRAINT uq_asset_tag UNIQUE (asset_tag) NOT NULL,
    asset_type    VARCHAR (50)  NOT NULL,
    serial_number VARCHAR (100) NOT NULL,
    modell        VARCHAR (100) NOT NULL,
    statuss       VARCHAR (30)  DEFAULT 'Available' NOT NULL,
    assigned_to   INT           NULL,
    purchased_at  DATE          DEFAULT GETDATE() NOT NULL,
    FOREIGN KEY (assigned_to) REFERENCES USERR (userID) ON DELETE SET NULL ON UPDATE NO ACTION,
    CONSTRAINT ck_statuss_ASSET CHECK (statuss IN (
        'Available',
        'Assigned',
        'Retired',
        'In Repair'
    ))
);

CREATE TABLE TICKET (
    ticket_id     INT           IDENTITY (1, 1) PRIMARY KEY,
    ticket_number VARCHAR (30)  CONSTRAINT uq_ticket_number UNIQUE (ticket_number) NOT NULL,
    requester_id  INT           NOT NULL,
    team_id       INT           NOT NULL,
    asset_id      INT           NULL,
    title         VARCHAR (30)  NOT NULL,
    descriptionn  VARCHAR (100) NOT NULL,
    category      VARCHAR (30)  NOT NULL,
    priorityy     VARCHAR (30)  DEFAULT 'Medium' NOT NULL,
    statuss       VARCHAR (30)  DEFAULT 'Open' NOT NULL,
    created_at    DATETIME      DEFAULT GETDATE() NOT NULL,
    updated_at    DATETIME      DEFAULT GETDATE() NOT NULL,
    closed_at     DATETIME     ,
    FOREIGN KEY (requester_id) REFERENCES USERR (userID) ON DELETE NO ACTION ON UPDATE NO ACTION,
    FOREIGN KEY (team_id) REFERENCES TEAM (team_id) ON DELETE NO ACTION ON UPDATE NO ACTION,
    FOREIGN KEY (asset_id) REFERENCES ASSET (asset_id) ON DELETE SET NULL ON UPDATE NO ACTION,
    CONSTRAINT ck_priorityy_TICKET CHECK (priorityy IN (
        'Low',
        'Medium',
        'High',
        'Critical'
    )),
    CONSTRAINT ck_statuss_TICKET CHECK (statuss IN (
        'Open',
        'In Progress',
        'Pending',
        'Resolved',
        'Closed'
    )),
    CONSTRAINT ck_ticket_closed_at CHECK ((statuss = 'Closed'
                                           AND closed_at IS NOT NULL)
                                          OR (statuss <> 'Closed'
                                              AND closed_at IS NULL))
);

CREATE TABLE TICKET_SLA (
    sla_id                INT      IDENTITY (1, 1) PRIMARY KEY,
    ticket_id             INT      CONSTRAINT uq_ticket_id UNIQUE (ticket_id) NOT NULL,
    target_response_min   INT      NOT NULL,
    target_resolution_min INT      NOT NULL,
    first_response_at     DATETIME NULL,
    resolved_at           DATETIME NULL,
    breached              BIT      DEFAULT 0 NOT NULL,
    FOREIGN KEY (ticket_id) REFERENCES TICKET (ticket_id) ON DELETE CASCADE ON UPDATE NO ACTION,
    CONSTRAINT ck_target_response_min CHECK (target_response_min > 0),
    CONSTRAINT ck_target_resolution_min CHECK (target_resolution_min > 0)
);

CREATE TABLE TICKET_ASSIGNMENT (
    assignment_id  INT          IDENTITY (1, 1) PRIMARY KEY,
    ticket_id      INT          NOT NULL,
    technician_id  INT          NOT NULL,
    assigned_by    INT          NOT NULL,
    assigned_at    DATETIME     DEFAULT GETDATE() NOT NULL,
    responsibility VARCHAR (50) DEFAULT 'Primary' NOT NULL,
    statuss        VARCHAR (50) DEFAULT 'Assigned' NOT NULL,
    FOREIGN KEY (ticket_id) REFERENCES TICKET (ticket_id) ON DELETE CASCADE ON UPDATE NO ACTION,
    FOREIGN KEY (technician_id) REFERENCES USERR (userID) ON DELETE NO ACTION ON UPDATE NO ACTION,
    FOREIGN KEY (assigned_by) REFERENCES USERR (userID) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT uq_ticket_assignment_ticket_tech UNIQUE (ticket_id, technician_id),
    CONSTRAINT ck_status_TICKET_ASSIGNMENT CHECK (statuss IN (
        'Assigned',
        'In Progress',
        'Completed',
        'Reassigned'
    )),
    CONSTRAINT ck_responsibility CHECK (responsibility IN (
        'Primary',
        'Secondary',
        'Reviewer'
    ))
);

CREATE TABLE TICKET_COMMENT (
    comment_id  INT      IDENTITY (1, 1) PRIMARY KEY,
    ticket_id   INT      NOT NULL,
    userID      INT      NOT NULL,
    content     TEXT     NOT NULL,
    is_internal BIT      DEFAULT 0 NOT NULL,
    created_at  DATETIME DEFAULT GETDATE() NOT NULL,
    updated_at  DATETIME DEFAULT GETDATE() NOT NULL,
    FOREIGN KEY (ticket_id) REFERENCES TICKET (ticket_id) ON DELETE CASCADE ON UPDATE NO ACTION,
    FOREIGN KEY (userID) REFERENCES USERR (userID) ON DELETE NO ACTION ON UPDATE NO ACTION
);
