CREATE TABLE Employee (
  EmployeeID INTEGER NOT NULL,
  Name VARCHAR(100) NOT NULL,
  Email VARCHAR(100) NOT NULL,
  HireDate DATE NOT NULL,
  Salary DECIMAL(10,2) NOT NULL,
  CONSTRAINT pk_employee PRIMARY KEY (EmployeeID),
  CONSTRAINT uq_employee_email UNIQUE (Email)
);

CREATE TABLE Project (
  ProjectID INTEGER NOT NULL,
  Name VARCHAR(100) NOT NULL,
  Status VARCHAR(30) NOT NULL,
  CONSTRAINT pk_project PRIMARY KEY (ProjectID)
);

CREATE TABLE WorksOn (
  EmployeeID INTEGER NOT NULL,
  ProjectID INTEGER NOT NULL,
  CONSTRAINT pk_workson PRIMARY KEY (EmployeeID, ProjectID),
  CONSTRAINT fk_workson_employee FOREIGN KEY (EmployeeID) REFERENCES Employee (EmployeeID),
  CONSTRAINT fk_workson_project FOREIGN KEY (ProjectID) REFERENCES Project (ProjectID)
);

CREATE TABLE Publisher (
  PublisherID INTEGER NOT NULL,
  Name VARCHAR(100) NOT NULL,
  Country VARCHAR(60),
  CONSTRAINT pk_publisher PRIMARY KEY (PublisherID)
);

CREATE TABLE Game (
  GameID INTEGER NOT NULL,
  Title VARCHAR(150) NOT NULL,
  Engine VARCHAR(60),
  ProjectID INTEGER NOT NULL,
  PublisherID INTEGER NOT NULL,
  CONSTRAINT pk_game PRIMARY KEY (GameID),
  CONSTRAINT uq_game_project UNIQUE (ProjectID),
  CONSTRAINT fk_game_project FOREIGN KEY (ProjectID) REFERENCES Project (ProjectID),
  CONSTRAINT fk_game_publisher FOREIGN KEY (PublisherID) REFERENCES Publisher (PublisherID)
);

CREATE TABLE GameGenre (
  Genre VARCHAR(50) NOT NULL,
  GameID INTEGER NOT NULL,
  CONSTRAINT pk_gamegenre PRIMARY KEY (Genre, GameID),
  CONSTRAINT fk_gamegenre_game FOREIGN KEY (GameID) REFERENCES Game (GameID)
);

CREATE TABLE Platform (
  PlatformID INTEGER NOT NULL,
  PlatformName VARCHAR(50) NOT NULL,
  CONSTRAINT pk_platform PRIMARY KEY (PlatformID)
);

CREATE TABLE GamePlatform (
  GameID INTEGER NOT NULL,
  PlatformID INTEGER NOT NULL,
  CONSTRAINT pk_gameplatform PRIMARY KEY (GameID, PlatformID),
  CONSTRAINT fk_gameplatform_game FOREIGN KEY (GameID) REFERENCES Game (GameID),
  CONSTRAINT fk_gameplatform_platform FOREIGN KEY (PlatformID) REFERENCES Platform (PlatformID)
);

CREATE TABLE Review (
  ReviewID INTEGER NOT NULL,
  Text VARCHAR(2000),
  GameID INTEGER NOT NULL,
  CONSTRAINT pk_review PRIMARY KEY (ReviewID),
  CONSTRAINT fk_review_game FOREIGN KEY (GameID) REFERENCES Game (GameID)
);