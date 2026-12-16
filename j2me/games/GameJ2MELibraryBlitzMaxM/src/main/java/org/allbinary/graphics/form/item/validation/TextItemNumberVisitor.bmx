' Generated Code Do Not Modify
' package org.allbinary.graphics.form.item.validation
' juses Visitor LogUtil BooleanFactory StringValidationUtil TextNotificationUtil CommonStrings Exception

Type TextItemNumberVisitor Extends Visitor
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TextItemNumberVisitor()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_TextItemNumberVisitor:TextItemNumberVisitor()
        Self.jinit_Visitor()
        Self.jfields_TextItemNumberVisitor()
        Return Self
    End Method
    

    Method visit:Object(anyType:Object)
        Local value:String = String(anyType)
        If (value).Length < 2 Then
            Local stringValidationUtil_l:StringValidationUtil = StringValidationUtil_S.getInstance()
            If stringValidationUtil_l.isNumber(value) Then
                Return BooleanFactory_S.getInstance().TRUE_
            Else
                Try
                    TextNotificationUtil_S.getInstance().fireError("Numbers Only")
                Catch e:Exception
                    Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                    Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.VISIT, e)
                End Try
                Return BooleanFactory_S.getInstance().FALSE_
            End If
        Else
            Return BooleanFactory_S.getInstance().FALSE_
        End If
        Return Null
    End Method
End Type

Type TextItemNumberVisitor_S
    Global jinst:TextItemNumberVisitor_S

    Function jc:TextItemNumberVisitor_S()
        If jinst = Null Then
            jinst = New TextItemNumberVisitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

