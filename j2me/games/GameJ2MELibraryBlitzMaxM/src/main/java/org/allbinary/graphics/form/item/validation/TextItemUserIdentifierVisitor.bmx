' Generated Code Do Not Modify
' package org.allbinary.graphics.form.item.validation
' juses Visitor LogUtil BooleanFactory StringValidationUtil TextNotificationUtil CommonStrings Exception

Type TextItemUserIdentifierVisitor Extends Visitor
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TextItemUserIdentifierVisitor()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_TextItemUserIdentifierVisitor:TextItemUserIdentifierVisitor()
        Self.jinit_Visitor()
        Self.jfields_TextItemUserIdentifierVisitor()
        Return Self
    End Method
    

    Method visit:Object(anyType:Object)
        Local value:String = String(anyType)
        If (value).Length < 2 Then
            Local charValue:Int = (value)[0]
            Local stringValidationUtil_l:StringValidationUtil = StringValidationUtil_S.getInstance()
            If stringValidationUtil_l.isNumber(value) Then
                Return BooleanFactory_S.getInstance().TRUE_
            ElseIf Self.isLetter(charValue) Then
                Return BooleanFactory_S.getInstance().TRUE_
            Else
                Try
                    TextNotificationUtil_S.getInstance().fireError("Only Letters & Numbers Allowed")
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
    

    Method isLetter:Int(charValue:Int)
        Local value:Int = charValue
        Return (((value > 64) And (value < 91)) Or ((value > 96) And (value < 123)))
    End Method
End Type

Type TextItemUserIdentifierVisitor_S
    Global jinst:TextItemUserIdentifierVisitor_S

    Function jc:TextItemUserIdentifierVisitor_S()
        If jinst = Null Then
            jinst = New TextItemUserIdentifierVisitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

