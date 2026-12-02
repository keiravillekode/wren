from lib import expect_aborts, expect_equal, indent, is_error, wren_value


def tree(node):
    """Render a canonical tree node as a multi-line Wren map."""
    if not node:
        return "null"
    entries = [
        f'"data": {wren_value(node["v"])}',
        f'"left": {tree(node["l"])}',
        f'"right": {tree(node["r"])}',
    ]
    return "{\n" + indent(",\n".join(entries)) + "\n}"


def gen_case(case):
    inp = case["input"]
    call = "Satellite.treeFromTraversals(preorder, inorder)"
    lines = [
        f"var preorder = {wren_value(inp['preorder'])}",
        f"var inorder = {wren_value(inp['inorder'])}",
    ]
    if is_error(case["expected"]):
        return lines + [expect_aborts(call, case["expected"]["error"])]
    expected = tree(case["expected"])
    return lines + [f"var tree = {call}", expect_equal("tree.data", expected)]
