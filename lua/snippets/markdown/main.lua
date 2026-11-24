return {
	ms({ common = { regTrig=true, snippetType="autosnippet" }, "^(>*)mu;", "^(>*)ьгж" }, {
		f(function(args, snip) return snip.captures[1]..">[!multi-column]" end, {}),
		t({"", ""}),
		f(function(args, snip) return snip.captures[1]..">>" end, {}),
	}),

	ms({ common = { regTrig=true, snippetType="autosnippet" },"^(>*)lo;", "^(>*)дщж" }, {
		f(function(args, snip) return snip.captures[1]..">[!look]" end, {}),
		t({"", ""}),
		f(function(args, snip) return snip.captures[1]..">" end, {}),
	}),

	s({ trig="Ъ", wordTrig=false, snippetType="autosnippet" }, {
		t("|")
	}),
	s({ trig="^Ю", regTrig=true, snippetType="autosnippet" }, {
		t(">")
	}),
	s({ trig="^:", regTrig=true, snippetType="autosnippet" }, {
		t("^")
	}),

	s({ trig="(%[%[.*)№", regTrig=true, snippetType="autosnippet" }, {
		f(function(args, snip)
			vim.schedule(function()
				require("blink.cmp").show()
			end
		)
		return snip.captures[1].."#" end, {})
	}),
	s({ trig="#:", wordTrig=false, snippetType="autosnippet" }, {
		t("#^")
	}),
	s({ trig="№:", wordTrig=false, snippetType="autosnippet" }, {
		t("#^")
	}),
	s({ trig="$", wordTrig=false, snippetType="autosnippet" }, {
		t("\\$")
	}),

	--s({ trig = "table" }, fmta([[
	--|<>||||
	--|--|--|--|--|
	--|||||
	--]], { i(1) }), { condition = math })

}
