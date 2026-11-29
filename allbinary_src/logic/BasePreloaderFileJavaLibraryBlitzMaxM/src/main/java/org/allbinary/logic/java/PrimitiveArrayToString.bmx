' Generated Code Do Not Modify
' package org.allbinary.logic.java
' juses StringMaker

Type PrimitiveArrayToString Extends JObject

    Method jinit_PrimitiveArrayToString:PrimitiveArrayToString()
        Return Self
    End Method
End Type

Type PrimitiveArrayToString_S
    Global jinst:PrimitiveArrayToString_S

    Function jc:PrimitiveArrayToString_S()
        If jinst = Null Then
            jinst = New PrimitiveArrayToString_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function toString:String(floats:Float[])
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < floats.Length
            stringBuffer.appendfloat(floats[index])
                index :+ 1
            Wend
        End If
        Return stringBuffer.toString()
    End Function
End Type

