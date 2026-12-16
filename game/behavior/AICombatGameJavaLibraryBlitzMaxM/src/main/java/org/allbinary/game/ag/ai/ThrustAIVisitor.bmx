' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai
' juses Visitor LogUtil BooleanFactory JBoolean BasicAI Canvas CommonStrings Exception

Type ThrustAIVisitor Extends Visitor
    Field logUtil_t:LogUtil
    Field TRUE__ThrustAIVisitor:JBoolean

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ThrustAIVisitor()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.TRUE__ThrustAIVisitor = BooleanFactory_S.getInstance().TRUE_
    End Method
    

    Method jinit_ThrustAIVisitor:ThrustAIVisitor()
        Self.jinit_Visitor()
        Self.jfields_ThrustAIVisitor()
        Return Self
    End Method
    

    Method visit:Object(anyType:Object)
        Try
            Local basicAI_l:BasicAI = BasicAI(anyType)
            basicAI_l.processKeyAI(Canvas_S.jc().UP)
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.VISIT, e)
        End Try
        Return Self.TRUE__ThrustAIVisitor
    End Method
End Type

Type ThrustAIVisitor_S
    Global jinst:ThrustAIVisitor_S

    Function jc:ThrustAIVisitor_S()
        If jinst = Null Then
            jinst = New ThrustAIVisitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

