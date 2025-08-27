grammar Calculator;

// Parser Rules (解析规则)
// 以小写字母开头，定义语言的语法结构

// prog 是最顶层的规则，表示一个程序可以包含一个或多个表达式。
prog: expr+ ;

// expr 规则定义了表达式的不同形式
// ANTLR4 会根据规则的顺序处理优先级，排在后面的规则优先级更高
// 因此，乘除（MulDiv）的优先级高于加减（AddSub）
expr
    : expr ('*'|'/') expr            # MulDiv  // 乘法和除法
    | expr ('+'|'-') expr            # AddSub  // 加法和减法
    | INT                          # Int     // 整数
    | '(' expr ')'                 # Parens  // 括号
    | expr ASSIGN expr             # ASSIGN // 等号
    ;

// Lexer Rules (词法规则)
// 以大写字母开头，将输入字符串分解成 Token

ASSIGN: '=';
INT : [0-9]+ ;
WS  : [ \t\r\n]+ -> skip ; // 忽略所有空白字符，使其不影响解析树