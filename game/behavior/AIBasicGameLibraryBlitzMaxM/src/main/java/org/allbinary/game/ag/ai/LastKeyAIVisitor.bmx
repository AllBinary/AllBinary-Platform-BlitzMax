' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai
' juses Visitor LogUtil BooleanFactory JBoolean BasicAI CommonStrings Exception

Type LastKeyAIVisitor Extends Visitor
    Field logUtil_t:LogUtil
    Field TRUE__LastKeyAIVisitor:JBoolean

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LastKeyAIVisitor()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.TRUE__LastKeyAIVisitor = BooleanFactory_S.getInstance().TRUE_
    End Method
    

    Method jinit_LastKeyAIVisitor:LastKeyAIVisitor()
        Self.jinit_Visitor()
        Self.jfields_LastKeyAIVisitor()
        Return Self
    End Method
    

    Method visit:Object(anyType:Object)
        Try
            Local basicAI_l:BasicAI = BasicAI(anyType)
            Local key:Int = basicAI_l.getLastKey()
            If key <> -1 Then
                basicAI_l.processKeyAI(key)
            End If
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.VISIT, e)
        End Try
        Return Self.TRUE__LastKeyAIVisitor
    End Method
End Type

Type LastKeyAIVisitor_S
    Global jinst:LastKeyAIVisitor_S

    Function jc:LastKeyAIVisitor_S()
        If jinst = Null Then
            jinst = New LastKeyAIVisitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

