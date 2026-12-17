-- PMS HRM MySQL 8 schema starter. Illustrative demo only; no real employee data.
CREATE DATABASE IF NOT EXISTS pms_hrm CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE pms_hrm;

CREATE TABLE departments (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE,
  head_employee_id BIGINT UNSIGNED NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  employee_code VARCHAR(24) NOT NULL UNIQUE,
  first_name VARCHAR(80) NOT NULL,
  last_name VARCHAR(80) NOT NULL,
  work_email VARCHAR(254) NOT NULL UNIQUE,
  phone VARCHAR(32) NULL,
  job_title VARCHAR(120) NOT NULL,
  department_id BIGINT UNSIGNED NULL,
  manager_id BIGINT UNSIGNED NULL,
  location VARCHAR(100) NULL,
  employment_status ENUM('active','on_leave','inactive') NOT NULL DEFAULT 'active',
  employment_type ENUM('full_time','part_time','contractor','intern') NOT NULL DEFAULT 'full_time',
  joined_on DATE NOT NULL,
  avatar_url VARCHAR(500) NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_employee_department FOREIGN KEY (department_id) REFERENCES departments(id) ON DELETE SET NULL,
  CONSTRAINT fk_employee_manager FOREIGN KEY (manager_id) REFERENCES employees(id) ON DELETE SET NULL,
  INDEX idx_employee_status (employment_status), INDEX idx_employee_department (department_id)
);
ALTER TABLE departments ADD CONSTRAINT fk_department_head FOREIGN KEY (head_employee_id) REFERENCES employees(id) ON DELETE SET NULL;
CREATE TABLE salary_structures (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  employee_id BIGINT UNSIGNED NOT NULL,
  effective_from DATE NOT NULL,
  currency CHAR(3) NOT NULL DEFAULT 'INR',
  basic_monthly DECIMAL(13,2) NOT NULL,
  hra_monthly DECIMAL(13,2) NOT NULL DEFAULT 0,
  allowances_monthly DECIMAL(13,2) NOT NULL DEFAULT 0,
  demo_deductions_monthly DECIMAL(13,2) NOT NULL DEFAULT 0,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_salary_employee FOREIGN KEY (employee_id) REFERENCES employees(id) ON DELETE CASCADE,
  UNIQUE KEY uq_salary_effective (employee_id,effective_from)
);
CREATE TABLE attendance_records (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  employee_id BIGINT UNSIGNED NOT NULL,
  work_date DATE NOT NULL,
  status ENUM('present','absent','half_day','late','on_leave') NOT NULL,
  check_in DATETIME NULL,
  check_out DATETIME NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_attendance_employee FOREIGN KEY (employee_id) REFERENCES employees(id) ON DELETE CASCADE,
  UNIQUE KEY uq_attendance_employee_date (employee_id,work_date)
);
CREATE TABLE leave_requests (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  employee_id BIGINT UNSIGNED NOT NULL,
  leave_type ENUM('annual','sick','personal','other') NOT NULL,
  starts_on DATE NOT NULL,
  ends_on DATE NOT NULL,
  reason VARCHAR(1000) NULL,
  status ENUM('pending','approved','declined','cancelled') NOT NULL DEFAULT 'pending',
  reviewed_by BIGINT UNSIGNED NULL,
  reviewed_at DATETIME NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_leave_employee FOREIGN KEY (employee_id) REFERENCES employees(id) ON DELETE CASCADE,
  CONSTRAINT fk_leave_reviewer FOREIGN KEY (reviewed_by) REFERENCES employees(id) ON DELETE SET NULL,
  INDEX idx_leave_status_dates (status,starts_on,ends_on)
);
CREATE TABLE payroll_runs (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  period_start DATE NOT NULL,
  period_end DATE NOT NULL,
  status ENUM('draft','review','approved','paid') NOT NULL DEFAULT 'draft',
  currency CHAR(3) NOT NULL DEFAULT 'INR',
  is_demo_calculation BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY uq_payroll_period (period_start,period_end)
);
CREATE TABLE payroll_items (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  payroll_run_id BIGINT UNSIGNED NOT NULL,
  employee_id BIGINT UNSIGNED NOT NULL,
  basic DECIMAL(13,2) NOT NULL,
  hra DECIMAL(13,2) NOT NULL DEFAULT 0,
  allowances DECIMAL(13,2) NOT NULL DEFAULT 0,
  pf_demo DECIMAL(13,2) NOT NULL DEFAULT 0,
  professional_tax_demo DECIMAL(13,2) NOT NULL DEFAULT 0,
  tds_demo DECIMAL(13,2) NOT NULL DEFAULT 0,
  net_demo DECIMAL(13,2) NOT NULL,
  CONSTRAINT fk_pay_item_run FOREIGN KEY (payroll_run_id) REFERENCES payroll_runs(id) ON DELETE CASCADE,
  CONSTRAINT fk_pay_item_employee FOREIGN KEY (employee_id) REFERENCES employees(id) ON DELETE RESTRICT,
  UNIQUE KEY uq_payroll_employee (payroll_run_id,employee_id)
);
CREATE TABLE candidates (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  full_name VARCHAR(160) NOT NULL,
  email VARCHAR(254) NOT NULL,
  job_title VARCHAR(120) NOT NULL,
  stage ENUM('applied','screening','interview','offer','hired','rejected') NOT NULL DEFAULT 'applied',
  applied_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_candidate_stage (stage)
);

