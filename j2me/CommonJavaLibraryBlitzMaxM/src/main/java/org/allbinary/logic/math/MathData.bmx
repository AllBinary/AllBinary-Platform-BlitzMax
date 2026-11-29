' Generated Code Do Not Modify
' package org.allbinary.logic.math
' juses CommonSeps CommonPhoneStrings

Type MathData Extends JObject
    Field EQUALS:String
    Field PLUS:String
    Field GREATER_THAN:String
    Field MINUS:String
    Field DIVIDE:String
    Field MULTIPLY:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MathData()
        Self.PLUS = "+"
        Self.GREATER_THAN = ">"
    End Method
    

    Method jinit_MathData:MathData()
        Self.jfields_MathData()
        Local commonSeps_l:CommonSeps = CommonSeps_S.getInstance()
        Self.EQUALS = commonSeps_l.EQUALS
        Self.MINUS = commonSeps_l.DASH
        Self.DIVIDE = commonSeps_l.FORWARD_SLASH
        Self.MULTIPLY = CommonPhoneStrings_S.getInstance().STAR
        Return Self
    End Method
End Type

Type MathData_S
    Global jinst:MathData_S
    Field instance:MathData

    Function jc:MathData_S()
        If jinst = Null Then
            jinst = New MathData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New MathData.jinit_MathData()
    End Method
    

    Function getInstance:MathData()
        Return MathData_S.jc().instance
    End Function
End Type

