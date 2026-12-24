(module_nonansi_header name: (simple_identifier) @name) @definition.module
(module_ansi_header name: (simple_identifier) @name) @definition.module

(interface_nonansi_header name: (simple_identifier) @name) @definition.interface
(interface_ansi_header name: (simple_identifier) @name) @definition.interface

(program_nonansi_header name: (simple_identifier) @name) @definition.module
(program_ansi_header name: (simple_identifier) @name) @definition.module

(package_declaration name: (simple_identifier) @name) @definition.module

(class_declaration name: (simple_identifier) @name) @definition.class
(interface_class_declaration name: (simple_identifier) @name) @definition.interface

(function_body_declaration name: (simple_identifier) @name) @definition.function
(task_body_declaration name: (simple_identifier) @name) @definition.function
(function_prototype name: (simple_identifier) @name) @definition.method
(task_prototype name: (simple_identifier) @name) @definition.method

(type_declaration type_name: (simple_identifier) @name) @definition.type

(text_macro_definition
  (text_macro_name (simple_identifier) @name)) @definition.macro

(module_instantiation instance_type: (simple_identifier) @name) @reference.module

(tf_call (hierarchical_identifier (simple_identifier) @name .)) @reference.call
(method_call_body name: (simple_identifier) @name) @reference.call
(text_macro_usage (simple_identifier) @name) @reference.call
