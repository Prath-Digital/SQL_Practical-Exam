from PIL import Image, ImageDraw, ImageFont

# Create a new image with white background
width, height = 1200, 800
image = Image.new('RGB', (width, height), 'white')
draw = ImageDraw.Draw(image)

# Load a font (use a default font or download one, e.g., Arial)
try:
    font = ImageFont.load_default()  # Default font, may vary
    # For better control, download a TTF font (e.g., Arial) and use:
    # font = ImageFont.truetype("arial.ttf", 12)  # Adjust path and size
except:
    font = ImageFont.load_default()
    print("Using default font. For better results, download a TTF font like Arial and specify the path.")

# Define table positions and sizes
table_size = (200, 150)  # Width, Height
padding = 20
table_data = {
    'Departments': {'x': 50, 'y': 50, 'attrs': ['*department_id', 'department_name']},
    'Faculty': {'x': 300, 'y': 50, 'attrs': ['*faculty_id', 'name', 'email', 'phone_number', '<i>department_id</i>']},
    'Students': {'x': 550, 'y': 50, 'attrs': ['*student_id', 'name', 'dob', 'gender', 'email', 'phone_number', 'address', 'admission_date', '<i>department_id</i>']},
    'Courses': {'x': 50, 'y': 250, 'attrs': ['*course_id', 'course_name', '<i>faculty_id</i>']},
    'Enrollments': {'x': 300, 'y': 250, 'attrs': ['*enrollment_id', '<i>student_id</i>', '<i>course_id</i>', 'enrollment_date']},
    'Attendance': {'x': 550, 'y': 250, 'attrs': ['*attendance_id', '<i>student_id</i>', '<i>course_id</i>', 'attendance_date', 'status']},
    'Grades': {'x': 800, 'y': 250, 'attrs': ['*grade_id', '<i>student_id</i>', '<i>course_id</i>', 'marks_obtained']}
}

# Draw tables
for table, data in table_data.items():
    x, y = data['x'], data['y']
    # Draw table border
    draw.rectangle([x, y, x + table_size[0], y + table_size[1]], outline='black', width=2)
    # Draw table name
    draw.text((x + padding, y + padding), table, fill='black', font=font)
    # Draw attributes
    for i, attr in enumerate(data['attrs'], 1):
        draw.text((x + padding, y + 30 + i * 15), attr, fill='black', font=font)

# Draw relationships (1:N) with arrows
relationships = [
    ('Departments', 'Faculty', '1:N', 'One department has many faculty'),
    ('Departments', 'Students', '1:N', 'One department has many students'),
    ('Faculty', 'Courses', '1:N', 'One faculty teaches many courses'),
    ('Students', 'Enrollments', '1:N', 'One student has many enrollments'),
    ('Courses', 'Enrollments', '1:N', 'One course has many enrollments'),
    ('Students', 'Attendance', '1:N', 'One student has many attendance records'),
    ('Courses', 'Attendance', '1:N', 'One course has many attendance records'),
    ('Students', 'Grades', '1:N', 'One student has many grades'),
    ('Courses', 'Grades', '1:N', 'One course has many grades')
]

for source, target, cardinality, label in relationships:
    sx, sy = table_data[source]['x'] + table_size[0] // 2, table_data[source]['y'] + table_size[1]
    tx, ty = table_data[target]['x'] + table_size[0] // 2, table_data[target]['y']
    # Draw line
    draw.line([sx, sy, tx, ty], fill='black', width=1)
    # Draw arrow (crows-foot for N)
    draw.polygon([(tx - 5, ty - 5), (tx + 5, ty), (tx - 5, ty + 5)], fill='black')
    # Add label
    draw.text(((sx + tx) // 2, (sy + ty) // 2), f'{cardinality}\n{label}', fill='black', font=font)

# Save the image
output_path = 'student_performance_erd.png'
image.save(output_path)
print(f"ERD has been generated as '{output_path}' in the current directory!")

# Optional: Open the image (Windows-specific)
import os
os.startfile(output_path)