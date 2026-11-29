' Generated Code Do Not Modify
' package org.allbinary.logic.java.array
' juses StringMaker

Type IntArrayUtil Extends JObject
    

    Method jinit_IntArrayUtil:IntArrayUtil()
        Return Self
    End Method
End Type

Type IntArrayUtil_S
    Global jinst:IntArrayUtil_S

    Function jc:IntArrayUtil_S()
        If jinst = Null Then
            jinst = New IntArrayUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function toString:String(array:Int[])
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < array.Length
            stringBuffer.appendint(array[index])
            If index < array.Length Then
                stringBuffer.append(", ")
            End If
                index :+ 1
            Wend
        End If
        Return stringBuffer.toString()
    End Function
    

    Function toString:String(array:Int[][])
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < array.Length
            stringBuffer.append("{")
            If 1 Then
                Local index2:Int = 0
                #jl3
                While index2 < array[index].Length
                stringBuffer.appendint(Int(array[index][index2]))
                If index2 < (array[index].Length - 1) Then
                    stringBuffer.append(", ")
                End If
                    index2 :+ 1
                Wend
            End If
            stringBuffer.append("}")
            If index < (array.Length - 1) Then
                stringBuffer.append(", ~n")
            End If
                index :+ 1
            Wend
        End If
        Return stringBuffer.toString()
    End Function
    

    Function toString:String(array:Int[][][])
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        If 1 Then
            Local index:Int = 0
            #jl4
            While index < array.Length
            stringBuffer.append("{")
            If 1 Then
                Local index2:Int = 0
                #jl5
                While index2 < array[index].Length
                stringBuffer.append("{")
                If 1 Then
                    Local index3:Int = 0
                    #jl6
                    While index3 < array[index][index2].Length
                    stringBuffer.appendint(Int(array[index][index2][index3]))
                    If index3 < (array[index][index2].Length - 1) Then
                        stringBuffer.append(", ")
                    End If
                        index3 :+ 1
                    Wend
                End If
                stringBuffer.append("}")
                If index2 < (array[index].Length - 1) Then
                    stringBuffer.append(", ")
                End If
                    index2 :+ 1
                Wend
            End If
            stringBuffer.append("}")
            If index < (array.Length - 1) Then
                stringBuffer.append(", ~n")
            End If
                index :+ 1
            Wend
        End If
        Return stringBuffer.toString()
    End Function
End Type

