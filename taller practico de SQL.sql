use employees;
-- ¿Cuántos empleados hay en total en la base de datos?
select count(*) as total_empleados from employees;

-- ¿Cuál es el salario más alto y el salario más bajo que se ha pagado en la historia de la empresa?
select min(salary) as salario_minimo, max(salary) as salario_maximo from salaries;	

-- ¿Cuál es el salario promedio de todos los empleados?
select avg(salary) as salario_promedio from salaries;

-- Genera un reporte que muestre cuántos empleados hay de cada género (M y F).
SELECT gender, COUNT(*) AS total_empleados FROM employees GROUP BY gender;

-- ¿Cuántos empleados han ostentado cada cargo (title) a lo largo del tiempo? Ordena los resultados del cargo más común al menos común.
SELECT title, COUNT(*) AS total_empleados FROM titles GROUP BY title ORDER BY total_empleados DESC;

-- Muestra los cargos que han sido ocupados por más de 75,000 personas.
SELECT title, COUNT(*) AS total_empleados FROM titles GROUP BY title HAVING COUNT(*) > 75000 ORDER BY total_empleados DESC;

-- ¿Cuántos empleados masculinos y femeninos hay por cada cargo?
SELECT t.title, e.gender, COUNT(*) AS total FROM titles t JOIN employees e ON t.emp_no = e.emp_no GROUP BY t.title, e.gender ORDER BY t.title, e.gender;

-- Muestra una lista de todos los empleados (emp_no, first_name) junto al nombre del departamento en el que trabajan actualmente.
SELECT e.emp_no, e.first_name, d.dept_name FROM employees e JOIN dept_emp de ON e.emp_no = de.emp_no JOIN departments d ON de.dept_no = d.dept_no WHERE de.to_date = '9999-01-01';

-- Obtén el nombre y apellido de todos los empleados que trabajan en el departamento de "Marketing".
SELECT e.first_name, e.last_name FROM employees e JOIN dept_emp de ON e.emp_no = de.emp_no JOIN departments d ON de.dept_no = d.dept_no WHERE d.dept_name = 'Marketing' AND de.to_date = '9999-01-01';

-- Genera una lista de los gerentes de departamento (managers) actuales, mostrando su número de empleado, nombre completo y el nombre del departamento que dirigen.
SELECT dm.emp_no, e.first_name, e.last_name, d.dept_name FROM dept_manager dm JOIN employees e ON dm.emp_no = e.emp_no JOIN departments d ON dm.dept_no = d.dept_no WHERE dm.to_date = '9999-01-01';

-- Calcula el salario promedio actual para cada departamento. El reporte debe mostrar el nombre del departamento y su salario promedio.
SELECT d.dept_name, AVG(s.salary) AS salario_promedio FROM departments d JOIN dept_emp de ON d.dept_no = de.dept_no JOIN salaries s ON de.emp_no = s.emp_no WHERE de.to_date = '9999-01-01' AND s.to_date = '9999-01-01' GROUP BY d.dept_name ORDER BY salario_promedio DESC;

-- Muestra todos los cargos que ha tenido el empleado número 10006, junto con las fechas de inicio y fin de cada cargo.
SELECT emp_no, title, from_date, to_date FROM titles WHERE emp_no = 10006;

-- ¿Hay algún departamento que no tenga empleados asignados? (Esta consulta teórica te ayudará a entender LEFT JOIN).
SELECT d.dept_no, d.dept_name FROM departments d LEFT JOIN dept_emp de ON d.dept_no = de.dept_no  WHERE de.emp_no IS NULL;

-- Obtén el nombre, apellido y el salario actual de todos los empleados.
SELECT e.emp_no, e.first_name, e.last_name, s.salary FROM employees e JOIN salaries s ON e.emp_no = s.emp_no WHERE s.to_date = '9999-01-01';

-- Encuentra a todos los empleados cuyo salario actual es mayor que el promedio de la empresa.
SELECT e.emp_no, e.first_name, e.last_name, s.salary FROM employees e JOIN salaries s ON e.emp_no = s.emp_no WHERE s.to_date = '9999-01-01' AND s.salary > (SELECT AVG(salary) FROM salaries);

-- Mostrar nombre y apellido de todas las personas que son o han sido gerentes.
SELECT first_name, last_name FROM employees WHERE emp_no IN (SELECT emp_no FROM dept_manager);

-- Encontrar a todos los empleados que nunca han sido gerentes.
SELECT e.emp_no, e.first_name, e.last_name FROM employees e WHERE e.emp_no NOT IN (SELECT emp_no FROM dept_manager);

-- ¿Quién es el último empleado que fue contratado?
SELECT emp_no, first_name, last_name, hire_date FROM employees ORDER BY hire_date DESC LIMIT 1;

-- Obtener los nombres de los gerentes que han dirigido el departamento "Development".
SELECT e.first_name, e.last_name FROM employees e JOIN dept_manager dm ON e.emp_no = dm.emp_no JOIN departments d ON dm.dept_no = d.dept_no WHERE d.dept_name = 'Development';

-- Mostrar quién (o quiénes) tienen el salario más alto en la historia.
select emp_no as empleados, salary as SalarioMaximo from salaries where salary = (select max(salary) from salaries);

-- Muestra una lista de los primeros 100 empleados con su nombre y apellido combinados en una sola columna llamada nombre_completo.
select concat(first_name,' ',last_name) as Nombre_Completo from employees limit 100;

-- Calcula la antigüedad en años de cada empleado (desde hire_date hasta la fecha actual). Muestra el número de empleado y su antigüedad.
select emp_no, timestampdiff (year, hire_date, CURDATE()) as Antiguedad from employees;

-- Clasifica los salarios actuales de los empleados en tres categorías:
-- o 'Bajo': si es menor a 50,000.
-- o 'Medio': si está entre 50,000 y 90,000.
-- o 'Alto': si es mayor a 90,000.
select emp_no as NumeroEmpleado, salary as Salario, case when salary < 50000 then 'Bajo' when salary between 50000 and 90000 then 'Medio' when salary > 90000 then 'Alto' else null end as Categoria from salaries;

-- Genera un reporte que cuente cuántos empleados fueron contratados en cada mes del año (independientemente del año).
select month(hire_date) as Mes, count(*) as NumeroDeEmpleados from employees group by month(hire_date) order by Mes;

-- Crea una columna que muestre las iniciales de cada empleado (por ejemplo, para 'Georgi Facello' sería 'G.F.').
select emp_no , concat(left(first_name, 1), '.', left(last_name, 1)) as Iniciales from employees;

-- ¿Qué departamento tiene el salario promedio actual más alto?
select d.dept_no, d.dept_name, avg(salary) from salaries s join employees e on s.emp_no = e.emp_no join dept_emp de on e.emp_no = de.emp_no join departments d on de.dept_no = d.dept_no group by d.dept_name order by avg(salary) desc limit 1;

-- Encuentra al gerente que ha estado en su puesto por más tiempo. Muestra su nombre y el número de días en el cargo.
select e.first_name as Nombre, e.last_name as Apellido, datediff(dm.to_date, dm.from_date) as NumeroDias from dept_manager dm join employees e on dm.emp_no = e.emp_no order by NumeroDias desc limit 1;

-- Para el empleado 10001, calcula la diferencia entre su primer salario y su salario actual.
select employees.emp_no,first_name , case when hire_date = from_date then salary end as primer_salario,max(case when to_date = "9999-01-01" then salary end) -  max(case when hire_date = from_date then salary end) as diferencia, max(case when to_date = "9999-01-01" then salary end) as salario_actual from employees inner join salaries on employees.emp_no = salaries.emp_no where employees.emp_no = 10001;

-- Encuentra todos los pares de empleados que fueron contratados en la misma fecha.
select count(emp_no) as contador, e.hire_date from employees e group by hire_date having count(*) > 1 order by hire_date asc;

-- ¿Quién es el 'Senior Engineer' con el salario actual más alto en toda la empresa? Muestra su nombre, apellido y salario.
select e.first_name, e.last_name, max(salary), t.title from employees e join salaries s on e.emp_no = s.emp_no join titles t on e.emp_no = t.emp_no where t.title = 'senior engineer';