' Generated Code Do Not Modify
' package org.allbinary.logic.java.bool
' juses JBoolean

Type BooleanFactory Extends JObject
    Field TRUE_:JBoolean
    Field FALSE_:JBoolean
    Field TRUE_STRING:String
    Field FALSE_STRING:String
    Field YES:String
    Field NO:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BooleanFactory()
        Self.TRUE_ = New JBoolean.jinit_JBoolean(True)
        Self.FALSE_ = New JBoolean.jinit_JBoolean(False)
        Self.TRUE_STRING = Self.TRUE_.toString()
        Self.FALSE_STRING = Self.FALSE_.toString()
        Self.YES = "yes"
        Self.NO = "no"
    End Method

    Method jinit_BooleanFactory:BooleanFactory()
        Self.jfields_BooleanFactory()
        Return Self
    End Method
    

    Method toStringb:String(bool:Int)
        If bool Then
            Return Self.TRUE_STRING
        Else
            Return Self.FALSE_STRING
        End If
        Return ""
    End Method
End Type

Type BooleanFactory_S
    Global jinst:BooleanFactory_S
    Field instance:BooleanFactory

    Function jc:BooleanFactory_S()
        If jinst = Null Then
            jinst = New BooleanFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New BooleanFactory.jinit_BooleanFactory()
    End Method
    

    Function getInstance:BooleanFactory()
        Return BooleanFactory_S.jc().instance
    End Function
End Type

