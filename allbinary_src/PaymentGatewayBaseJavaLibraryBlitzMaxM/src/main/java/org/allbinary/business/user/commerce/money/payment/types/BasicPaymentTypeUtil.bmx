' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.types
' juses BasicArrayListD BasicArrayList BasicPaymentType Exception

Type BasicPaymentTypeUtil Extends JObject
    Field paymentTypeVector_BasicPaymentTypeUtil:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicPaymentTypeUtil()
        Self.paymentTypeVector_BasicPaymentTypeUtil = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_BasicPaymentTypeUtil:BasicPaymentTypeUtil()
        Self.jfields_BasicPaymentTypeUtil()
        Return Self
    End Method
    

    Method add(paymentType:BasicPaymentType)
        Self.paymentTypeVector_BasicPaymentTypeUtil.add(paymentType)
    End Method
    

    Method get:BasicPaymentType(paymentTypeString:String)
        Local size:Int = Self.paymentTypeVector_BasicPaymentTypeUtil.size()
        If 1 Then
            Local i:Int = 0
            #jl1
            While i < size
            Local paymentType:BasicPaymentType = BasicPaymentType(Self.paymentTypeVector_BasicPaymentTypeUtil.get(i))
            If (paymentType.getName()).Compare(paymentTypeString) = 0 Then
                Return paymentType
            End If
                i :+ 1
            Wend
        End If
        Throw New Exception.jinit_Exception("Unknown PaymentType: " + paymentTypeString)
    End Method
    

    Method isContain:Int(paymentType:BasicPaymentType)
        Return Self.paymentTypeVector_BasicPaymentTypeUtil.contains(paymentType)
    End Method
    

    Method difference:BasicArrayList(a_PaymentTypeVector:BasicArrayList)
        Local diff:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local size:Int = Self.paymentTypeVector_BasicPaymentTypeUtil.size()
        If 1 Then
            Local i:Int = 0
            #jl2
            While i < size
            Local paymentType:BasicPaymentType = BasicPaymentType(Self.paymentTypeVector_BasicPaymentTypeUtil.get(i))
            If (Not a_PaymentTypeVector.contains(paymentType)) Then
                diff.add(paymentType)
            End If
                i :+ 1
            Wend
        End If
        Return diff
    End Method
End Type

Type BasicPaymentTypeUtil_S
    Global jinst:BasicPaymentTypeUtil_S
    Field instance:BasicPaymentTypeUtil

    Function jc:BasicPaymentTypeUtil_S()
        If jinst = Null Then
            jinst = New BasicPaymentTypeUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New BasicPaymentTypeUtil.jinit_BasicPaymentTypeUtil()
    End Method
    
    

    Function getInstance:BasicPaymentTypeUtil()
        Return BasicPaymentTypeUtil_S.jc().instance
    End Function
End Type

