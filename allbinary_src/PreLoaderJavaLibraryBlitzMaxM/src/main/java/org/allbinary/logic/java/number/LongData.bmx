' Generated Code Do Not Modify
' package org.allbinary.logic.java.number
' juses JLong

Type LongData Extends JObject
    

    Method jinit_LongData:LongData()
        Return Self
    End Method
End Type

Type LongData_S
    Global jinst:LongData_S
    Field MAX_LONG_LENGTH:Int

    Function jc:LongData_S()
        If jinst = Null Then
            jinst = New LongData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.MAX_LONG_LENGTH = (New JLong.jinit_JLong(JLong_S.jc().MAX_VALUE).toString()).Length
    End Method
End Type

