from lib import expect_result, wren_value


def gen_command(command):
    name = command["command"]
    if name == "new":
        return "var stopwatch = Stopwatch.new()"
    arg = wren_value(command["by"]) if "by" in command else ""
    call = f"stopwatch.{name}({arg})"
    if "expected" not in command:
        return call
    return expect_result(call, command["expected"])


def gen_case(case):
    return [gen_command(command) for command in case["input"]["commands"]]
