# HES-SO Exam Template

`hesso-exam` is a [Typst](https://typst.app/) template for generating exam question sheets for HES-SO. It provides a simple way to define questions and their solutions

## Installation

This package is not yet published in the Typst _Universe_, but you can easily install it using the [`utpm`](https://github.com/typst-community/utpm) command line tool.

If you cloned this repository, install the package from the local path:

```bash
git clone https://github.com/hes-so/typst-exam.git
utpm pkg install typst-exam
```

Or install it directly from GitHub:

```bash
utpm pkg install https://github.com/hes-so/typst-exam.git
```

## Usage

### Initialise a new project

Use the Typst template to scaffold a new project:

```bash
typst init @local/hesso-exam my-exam
cd my-exam
```

### Compile the exam

```bash
# Student version (no solutions)
typst compile main.typ

# Solution version
typst compile --input solution=true main.typ exam-solutions.pdf
```

## Package information

| Field   | Value                                     |
|---------|-------------------------------------------|
| Name    | `hesso-exam`                              |
| Version | `0.1.0`                                   |
| License | CC0-1.0                                   |
| Author  | Jacques Supcik <jacques.supcik@hes-so.ch> |

## License

This project is licensed under the Creative Commons CC0-1.0 License. See the [LICENSE](LICENSE) file for details.

## Example Output

![alt text](thumbnail.png)