-- CreateSchema
CREATE SCHEMA IF NOT EXISTS "public";

-- CreateTable
CREATE TABLE "Report" (
    "reportId" TEXT NOT NULL,
    "url" TEXT NOT NULL,
    "timestamp" TEXT NOT NULL,
    "overallScore" INTEGER NOT NULL,
    "launchStatus" TEXT NOT NULL,
    "summary" TEXT NOT NULL,
    "categoryScores" TEXT NOT NULL,
    "results" TEXT NOT NULL,

    CONSTRAINT "Report_pkey" PRIMARY KEY ("reportId")
);

-- CreateTable
CREATE TABLE "Feedback" (
    "id" TEXT NOT NULL,
    "auditId" TEXT,
    "auditUrl" TEXT,
    "sessionId" TEXT,
    "rating" INTEGER,
    "helpful" BOOLEAN,
    "feedbackType" TEXT,
    "message" TEXT NOT NULL,
    "email" TEXT,
    "device" TEXT,
    "createdAt" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    "source" TEXT NOT NULL,

    CONSTRAINT "Feedback_pkey" PRIMARY KEY ("id")
);
