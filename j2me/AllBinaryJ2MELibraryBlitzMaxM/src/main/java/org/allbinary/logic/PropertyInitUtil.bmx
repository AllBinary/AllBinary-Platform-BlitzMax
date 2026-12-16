' Generated Code Do Not Modify
' package org.allbinary.logic
' juses CommonStrings LogUtil StringMaker

Type PropertyInitUtil Extends JObject

    Method jinit_PropertyInitUtil:PropertyInitUtil()
        Return Self
    End Method
End Type

Type PropertyInitUtil_S
    Global jinst:PropertyInitUtil_S
    Field instance:PropertyInitUtil

    Function jc:PropertyInitUtil_S()
        If jinst = Null Then
            jinst = New PropertyInitUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New PropertyInitUtil.jinit_PropertyInitUtil()
    End Method
    

    Function getInstance:PropertyInitUtil(value:Int)
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        logUtil_l.putF(New StringMaker.jinit_StringMaker().append("PropertyInitUtil: ").appendint(value).toString(), logUtil_l, commonStrings_l.CONSTRUCTOR_t)
        Return PropertyInitUtil_S.jc().instance
    End Function
End Type

