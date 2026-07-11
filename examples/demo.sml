(* demo.sml - build a deque, push/pop both ends, index into it, reverse it,
   map/filter it, and append two deques, printing the logical front-to-back
   sequence after each step. Deterministic: identical output on every run
   and both compilers. *)

structure D = Deque

fun showList xs = "[" ^ String.concatWith "," (List.map Int.toString xs) ^ "]"
fun showOpt NONE = "NONE"
  | showOpt (SOME x) = "SOME " ^ Int.toString x

val () = print "Deque built via fromList [1,2,3,4,5]:\n"
val d0 = D.fromList [1, 2, 3, 4, 5]
val () = print ("  toList        = " ^ showList (D.toList d0) ^ "\n")
val () = print ("  size          = " ^ Int.toString (D.size d0) ^ "\n")

val d1 = D.pushFront (0, d0)
val () = print ("  pushFront 0   = " ^ showList (D.toList d1) ^ "\n")
val d2 = D.pushBack (6, d1)
val () = print ("  pushBack 6    = " ^ showList (D.toList d2) ^ "\n")

val (front, d3) = valOf (D.popFront d2)
val () = print ("  popFront      = " ^ Int.toString front ^ ", rest = " ^ showList (D.toList d3) ^ "\n")
val (back, d4) = valOf (D.popBack d3)
val () = print ("  popBack       = " ^ Int.toString back ^ ", rest = " ^ showList (D.toList d4) ^ "\n")

val () = print ("  nth d4 2      = " ^ showOpt (D.nth d4 2) ^ "\n")
val () = print ("  nth d4 99     = " ^ showOpt (D.nth d4 99) ^ "\n")

val () = print ("  rev           = " ^ showList (D.toList (D.rev d4)) ^ "\n")
val () = print ("  map (*10)     = " ^ showList (D.toList (D.map (fn x => x * 10) d4)) ^ "\n")
val () = print ("  filter even   = " ^ showList (D.toList (D.filter (fn x => x mod 2 = 0) d4)) ^ "\n")
val () = print ("  append [7,8]  = " ^ showList (D.toList (D.append (d4, D.fromList [7, 8]))) ^ "\n")
