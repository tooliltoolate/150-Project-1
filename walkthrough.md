# MiniTS
## Types
Numbers, bools, strings, null

all function parameters and return types require types

Use KLang float for number

## keywords
let, optional type annotations
variable assignment as an expression?
if
while
arithmetic, comparisons, primitive equality, Boolean operations
lambdas? closures? higher order functions
immutable records and field access

## semantic wtv tf
conditions are type bool
+ either adds two numbers or concats two strings
other arithmetic is for numbers only

/ is numeric division

== only if types agree
&&, ||
=, assignment
eval order is left to right
function application

record types and record values?
initialization is mandatory and is evaled immediately
blocks and shit

## parser and shit
put AST definitions in syntax.kl
put parsers and shit in parser.kl
parsers should operate directly on text i.e. no lexing or tokenizing step

- identifier regex: [A-Za-z_][A-Za-z0-9_]* so first char is alphabet or underscore, and subsequent is alphanumeric or underscore

- strings use double quotes
- support \", \\, \n, \r, \t. 
- reject unknown escapes, unescaped newlines ?? and unterminated strings

! make a parser for whitespace and // comments!
! do not skip white space or comments inside identifiers, numbers, strings, or multi-character operators.
! require a identifier boundary after each keyword. basically fucking space.
! match operators using the longest availale spelling first so that => does not match =

and theres the fucking grammar

### parser requirements
! check out the haskell parser library!!
    - spec says to use chainl from haskell, learn what that is
    - haskell parser library can also be a source to study from

!TODO! read the shit in the middle of this paragraph

! preserve annotations for type checking
! reject any random non-whitespace, non-comment text

### reserved
let, if, else, while, true, false, null, number, boolean, string

# type shit
put the type checker in checker.kl

## types
types are number, bool, string, null, function, record

? how to compare funciton types?
compare parameters in order and return

? how to compare record types?
dont care about order. so its a set vs list type deal

! duplicate field and parameter names should be rejected

## type environment
 a "stack of finite scope maps" i guess by map is meant dictionary/environment
 shit we should support:
 push(T)
 local(T)
 T[x mapsto t] for adding a binding to innermost scope
 T_0 for a unique empty global scope


 ! so if a type env tries to evaluate an expression it yields a type, but executing a statement is different and yields a new environment


interface:
checkExpr    : Expr -> TypeEnv -> Result Type TypeError
checkStmt    : Stmt -> TypeEnv -> Result TypeEnv TypeError
checkProgram : Program -> Result Unit TypeError


# evaluating
put in eval.kl

## runtime values
either a number, bool, string??, null, record, or closure

## runtime environment
a persistent stack of scope dictionaries from identifiers to locations. a store is a dictionary from locations to values

we also need to support:
 push(T)
 local(T)
 T[x mapsto t] for adding a binding to innermost scope
 T_0 for a unique empty global scope

??? wtf is a location?

## statement evaluation, store, and closures

interface:
evalExpr    : Expr -> Env -> Store -> Result (Value, Store) RuntimeError
execStmt    : Stmt -> Env -> Store -> Result (Env, Store) RuntimeError
execProgram : Program -> Result Execution RuntimeError

# public interface and tests
put this in minits.kl

interface:
run       : String -> Result Execution Error
getGlobal : Execution -> String -> Option Value

so run i guess takes in a source code?

so apparently we should start with a parser, and then add type checking, and then add evaluation

