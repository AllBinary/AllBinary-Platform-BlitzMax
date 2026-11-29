' Generated Code Do Not Modify
' package org.allbinary.logic.control.crypt
' juses

Type Encoder Extends JObject
    

    Method jinit_Encoder:Encoder()
        Return Self
    End Method
End Type

Type Encoder_S
    Global jinst:Encoder_S

    Function jc:Encoder_S()
        If jinst = Null Then
            jinst = New Encoder_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function encode:String(value:Int[])
        Return ""
    End Function
    

    Function decode:Int[](value:String)
        Return Null
    End Function
End Type

