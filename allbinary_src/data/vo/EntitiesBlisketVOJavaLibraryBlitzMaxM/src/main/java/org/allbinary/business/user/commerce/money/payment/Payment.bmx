' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment
' juses PaymentInterface DomNodeInterface PaymentData EntryData SuperCrypt JInteger HashMap ServletRequest StringUtil JBoolean CreditCardType StdUtil ModDomHelper Node Document Exception

Type Payment Extends JObject Implements PaymentInterface, DomNodeInterface
    Field name_Payment:String
    Field expiration_Payment:String
    Field encryption_Payment:String
    Field number_Payment:String
    Field id_Payment:String
    Field type__Payment:String
    Field tenderType_Payment:String
    Field transactionType_Payment:String
    Field aba_Payment:String
    Field account_Payment:String
    Field accountType_Payment:String
    Field authorizationCode_Payment:String
    Field checkNumber_Payment:String
    Field checkType_Payment:String
    Field driversLicense_Payment:String
    Field magneticInkCheckReader_Payment:String
    Field isDefault_Payment_f:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_Payment()
        Self.isDefault_Payment_f = False
    End Method
    

    Method jinit_Payment:Payment(payment_l:HashMap)
        Self.jfields_Payment()
        Self.name_Payment = String(payment_l.get(PaymentData_S.jc().NAME))
        Self.type__Payment = String(payment_l.get(PaymentData_S.jc().TYPE_))
        Self.expiration_Payment = String(payment_l.get(PaymentData_S.jc().EXPIRATION))
        Self.encryption_Payment = String(payment_l.get(EntryData_S.getInstance().ENCRYPTION))
        Self.number_Payment = String(New SuperCrypt.jinit_SuperCrypt(New JInteger.jinit_JInteger(Self.encryption_Payment).intValue()).decrypt(String(payment_l.get(PaymentData_S.jc().NUMBER))))
        Self.id_Payment = String(payment_l.get(PaymentData_S.jc().ID))
        Local def:String = String(payment_l.get(EntryData_S.getInstance().DEFAULT_))
        If (def <> Null) And ((def).Compare(EntryData_S.getInstance().DEFAULT_) = 0) Then
            Self.isDefault_Payment_f = True
        Else
            Self.isDefault_Payment_f = False
        End If
        Self.tenderType_Payment = String(payment_l.get(PaymentData_S.jc().TENDERTYPE))
        Self.transactionType_Payment = String(payment_l.get(PaymentData_S.jc().TRANSACTIONTYPE))
        Self.aba_Payment = String(payment_l.get(PaymentData_S.jc().ABA))
        Self.account_Payment = String(payment_l.get(PaymentData_S.jc().ACCOUNT))
        Self.accountType_Payment = String(payment_l.get(PaymentData_S.jc().ACCOUNTTYPE))
        Self.authorizationCode_Payment = String(payment_l.get(PaymentData_S.jc().AUTHORIZATIONCODE))
        Self.checkNumber_Payment = String(payment_l.get(PaymentData_S.jc().CHECKNUMBER))
        Self.checkType_Payment = String(payment_l.get(PaymentData_S.jc().CHECKTYPE))
        Self.driversLicense_Payment = String(payment_l.get(PaymentData_S.jc().DRIVERSLICENSE))
        Self.magneticInkCheckReader_Payment = String(payment_l.get(PaymentData_S.jc().MAGNETICINKCHECKREADER))
        Return Self
    End Method
    

    Method jinit_Payment:Payment(request:ServletRequest)
        Self.jfields_Payment()
        Self.name_Payment = request.getParameter(PaymentData_S.jc().NAME)
        Self.type__Payment = request.getParameter(PaymentData_S.jc().TYPE_)
        Self.expiration_Payment = request.getParameter(PaymentData_S.jc().EXPIRATION)
        Self.number_Payment = request.getParameter(PaymentData_S.jc().NUMBER)
        Self.tenderType_Payment = request.getParameter(PaymentData_S.jc().TENDERTYPE)
        Self.transactionType_Payment = request.getParameter(PaymentData_S.jc().TRANSACTIONTYPE)
        Self.aba_Payment = request.getParameter(PaymentData_S.jc().ABA)
        Self.account_Payment = request.getParameter(PaymentData_S.jc().ACCOUNT)
        Self.accountType_Payment = request.getParameter(PaymentData_S.jc().ACCOUNTTYPE)
        Self.authorizationCode_Payment = request.getParameter(PaymentData_S.jc().AUTHORIZATIONCODE)
        Self.checkNumber_Payment = request.getParameter(PaymentData_S.jc().CHECKNUMBER)
        Self.checkType_Payment = request.getParameter(PaymentData_S.jc().CHECKTYPE)
        Self.driversLicense_Payment = request.getParameter(PaymentData_S.jc().DRIVERSLICENSE)
        Self.magneticInkCheckReader_Payment = request.getParameter(PaymentData_S.jc().MAGNETICINKCHECKREADER)
        Return Self
    End Method
    

    Method jinit_Payment:Payment()
        Self.jfields_Payment()
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        Local aFalse:JBoolean = JBoolean_S.jc().FALSE_
        If (Self.name_Payment = Null) Or ((Self.name_Payment).Compare(stringUtil_l.EMPTY_STRING) = 0) Then
            Return aFalse
        End If
        If (Self.type__Payment = Null) Or ((Self.type__Payment).Compare(stringUtil_l.EMPTY_STRING) = 0) Then
            Return aFalse
        End If
        If (Self.expiration_Payment = Null) Or ((Self.expiration_Payment).Compare(stringUtil_l.EMPTY_STRING) = 0) Then
            Return aFalse
        End If
        If (Self.number_Payment = Null) Or ((Self.number_Payment).Compare(stringUtil_l.EMPTY_STRING) = 0) Then
            Return aFalse
        End If
        If (Self.number_Payment).Length > CreditCardType_S.jc().MAXLEN Then
            Return aFalse
        End If
        Return JBoolean_S.jc().TRUE_
    End Method
    

    Method setTenderType(value:String)
        Self.tenderType_Payment = value
    End Method
    

    Method setTransactionType(value:String)
        Self.transactionType_Payment = value
    End Method
    

    Method setAuthorizationCode(value:String)
        Self.authorizationCode_Payment = value
    End Method
    

    Method setCheckType(value:String)
        Self.checkType_Payment = value
    End Method
    

    Method setCheckNumber(value:String)
        Self.checkNumber_Payment = value
    End Method
    

    Method setDriversLicense(value:String)
        Self.driversLicense_Payment = value
    End Method
    

    Method setMagneticInkCheckReader(value:String)
        Self.magneticInkCheckReader_Payment = value
    End Method
    

    Method setAba(value:String)
        Self.aba_Payment = value
    End Method
    

    Method setAccountType(value:String)
        Self.accountType_Payment = value
    End Method
    

    Method setName(value:String)
        Self.name_Payment = value
    End Method
    

    Method setType(value:String)
        Self.type__Payment = value
    End Method
    

    Method setExpiration(value:String)
        Self.expiration_Payment = value
    End Method
    

    Method setNumber(value:String)
        Self.number_Payment = value
    End Method
    

    Method getId:String()
        Return Self.id_Payment
    End Method
    

    Method getName:String()
        Return Self.name_Payment
    End Method
    

    Method getType:String()
        Return Self.type__Payment
    End Method
    

    Method getExpiration:String()
        Return Self.expiration_Payment
    End Method
    

    Method getEncryption:String()
        Return Self.encryption_Payment
    End Method
    

    Method getNumber:String()
        Return Self.number_Payment
    End Method
    

    Method getTenderType:String()
        Return Self.tenderType_Payment
    End Method
    

    Method getTransactionType:String()
        Return Self.transactionType_Payment
    End Method
    

    Method getAba:String()
        Return Self.aba_Payment
    End Method
    

    Method getAccount:String()
        Return Self.account_Payment
    End Method
    

    Method getAccountType:String()
        Return Self.accountType_Payment
    End Method
    

    Method getAuthorizationCode:String()
        Return Self.authorizationCode_Payment
    End Method
    

    Method getCheckNumber:String()
        Return Self.checkNumber_Payment
    End Method
    

    Method getCheckType:String()
        Return Self.checkType_Payment
    End Method
    

    Method getDriversLicense:String()
        Return Self.driversLicense_Payment
    End Method
    

    Method getMagneticInkCheckReader:String()
        Return Self.magneticInkCheckReader_Payment
    End Method
    

    Method getLastFour:String()
        If ((Self.number_Payment).Length > PaymentData_S.jc().MIN) And ((Self.number_Payment).Length <= PaymentData_S.jc().MAX) Then
            Return (Self.number_Payment)[(Self.number_Payment).Length - 4..]
        Else
            Return "Invalid #"
        End If
        Return ""
    End Method
    

    Method isDefault:Int()
        Return Self.isDefault_Payment_f
    End Method
    

    Method toHashMap:HashMap()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        hashMap_l.put(PaymentData_S.jc().NAME, Self.name_Payment)
        hashMap_l.put(PaymentData_S.jc().TYPE_, Self.type__Payment)
        hashMap_l.put(PaymentData_S.jc().EXPIRATION, Self.expiration_Payment)
        hashMap_l.put(PaymentData_S.jc().NUMBER, Self.getLastFour())
        hashMap_l.put(PaymentData_S.jc().TENDERTYPE, Self.tenderType_Payment)
        hashMap_l.put(PaymentData_S.jc().TRANSACTIONTYPE, Self.transactionType_Payment)
        hashMap_l.put(PaymentData_S.jc().ABA, Self.aba_Payment)
        hashMap_l.put(PaymentData_S.jc().ACCOUNT, Self.account_Payment)
        hashMap_l.put(PaymentData_S.jc().ACCOUNTTYPE, Self.accountType_Payment)
        hashMap_l.put(PaymentData_S.jc().AUTHORIZATIONCODE, Self.authorizationCode_Payment)
        hashMap_l.put(PaymentData_S.jc().CHECKNUMBER, Self.checkNumber_Payment)
        hashMap_l.put(PaymentData_S.jc().DRIVERSLICENSE, Self.driversLicense_Payment)
        hashMap_l.put(PaymentData_S.jc().MAGNETICINKCHECKREADER, Self.magneticInkCheckReader_Payment)
        If Self.isDefault_Payment_f Then
            hashMap_l.put(EntryData_S.getInstance().DEFAULT_, EntryData_S.getInstance().DEFAULT_)
        Else
            hashMap_l.put(EntryData_S.getInstance().DEFAULT_, StringUtil_S.getInstance().EMPTY_STRING)
        End If
        Return hashMap_l
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local hashMap_l:HashMap = Self.toHashMap()
        Local node_l:Node = ModDomHelper_S.createNameValueNodes(document_l, PaymentData_S.jc().PAYMENT, hashMap_l)
        Return node_l
    End Method
    

    Method toXmlDoc:Document()
        Return Null
    End Method
    

    Method view:String()
        Return ""
    End Method
    

    Method toValidationInfoDoc:Document()
        Return Null
    End Method
    

    Method toValidationInfoNode:Node(document_l:Document)
        Return Null
    End Method
    

    Method validationInfo:String()
        Return ""
    End Method
End Type

Type Payment_S
    Global jinst:Payment_S

    Function jc:Payment_S()
        If jinst = Null Then
            jinst = New Payment_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

