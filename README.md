# Does Shannon’s sequence covering the digits of each preceding sum contain every positive integer?

## Original statement

In Shannon’s sequence formed by choosing the least unused positive integer containing every digit of the preceding sum, does each positive integer $m$ occur as $a(n)$ for some $n\ge1$?

## Source or original work

Scott R. Shannon asked this in his December 2023 entry. His numerical observations concern the first fifty thousand terms.

## Definitions and assumptions

For a positive integer $x$, let $D(x)$ be the set of digits in its decimal expansion without leading zeros. Set $a(1)=1$. At each index $n\ge2$ put
$$S_n=\sum_{1\le i<n}a(i).$$
Take $a(n)$ to be the least positive integer $k$ absent from $a(1),\ldots,a(n-1)$ for which $D(S_n)\subseteq D(k)$. Extra digits and repeated digits are allowed.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Scott R. Shannon on the digits of the sum of all earlier terms

https://raw.githubusercontent.com/oeis/oeisdata/539e9c691cf8155b3c1aee211f57bd15f6acab75/seq/A368/A368347.seq

Paper 6b309dd0e12f3bcc63640ef4 / 3 / root

SHA-256: 38ce8368c93305ad03f532592205442b9678ea26f1977d942b021aa0c0064395

Scott R. Shannon, OEIS A368347, revision ten, lines five and six, the selection rule and the question of eventual occurrence of all positive numbers.

%N A368347 a(1) = 1; for n > 1, a(n) is the smallest positive integer that has not yet appeared which contains all the distinct digits of the sum of all previous terms a(1)..a(n-1).
%C A368347 The sequence is infinite, although it is unknown if all positive numbers eventually appear. In the first 50000 terms the smallest number not to have appeared is 3. In the same range the largest value is a(49134) = 1023548967, with the sum of all previous terms at that point being 553402987165.
