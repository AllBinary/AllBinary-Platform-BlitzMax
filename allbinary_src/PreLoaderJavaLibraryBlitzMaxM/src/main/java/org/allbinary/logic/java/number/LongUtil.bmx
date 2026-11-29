' Generated Code Do Not Modify
' package org.allbinary.logic.java.number
' juses StringMaker LongData CommonPhoneStrings

Type LongUtil Extends JObject
    

    Method jinit_LongUtil:LongUtil()
        Return Self
    End Method
End Type

Type LongUtil_S
    Global jinst:LongUtil_S

    Function jc:LongUtil_S()
        If jinst = Null Then
            jinst = New LongUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function fillIn:String(end_:String)
        Local frameStringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        If frameStringBuffer.length() < LongData_S.jc().MAX_LONG_LENGTH Then
            Local commonPhoneStrings_l:CommonPhoneStrings = CommonPhoneStrings_S.getInstance()
            Local size:Int = LongData_S.jc().MAX_LONG_LENGTH - frameStringBuffer.length()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                frameStringBuffer.append(commonPhoneStrings_l.ZERO)
                    index :+ 1
                Wend
            End If
        End If
        frameStringBuffer.append(end_)
        Return frameStringBuffer.toString()
    End Function
End Type

