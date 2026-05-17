// Database types for AutoService

export interface Car {
  id_car?: number
  manufacturer: string
  model: string
  note: string
}

export interface Client {
  id_client?: number
  last_name: string
  name: string
  telephone_number: string
}

export interface Employee {
  id_employee?: number
  last_name: string
  name: string
  patronymic: string
  job_title: string
  telephone_number: string
}

export interface Service {
  id_service?: number
  name: string
  starting_price: number
  note: string
}

export interface WorkDetails {
  id_service: number
  id_car: number
  id_client: number
  id_employee: number
  entry_date: string
  status: boolean
  summary_price: number | null
  car?: Car
  client?: Client
  employee?: Employee
  service?: Service
}

export interface CarForm {
  manufacturer: string
  model: string
  note: string
}

export interface ClientForm {
  last_name: string
  name: string
  telephone_number: string
}

export interface EmployeeForm {
  last_name: string
  name: string
  patronymic: string
  job_title: string
  telephone_number: string
}

export interface ServiceForm {
  name: string
  starting_price: number
  note: string
}

export interface WorkDetailsForm {
  id_service: number
  id_car: number
  id_client: number
  id_employee: number
  entry_date: string
  status: boolean
  summary_price: number | null
}
