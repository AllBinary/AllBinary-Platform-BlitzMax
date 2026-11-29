' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.types
' juses LogUtil CommonStrings BasicArrayListD BasicArrayList StringMaker AbPathData PaymentType Exception LogConfigTypes LogConfigTypeFactory StringValidationUtil URLGLOBALS FREEBLISKET_PATH_GLOBALS AbPath CryptFileReader TransformInfoObjectConfigData DomDocumentHelper Document PaymentGatewaysData NodeList Node DomSearchHelper EntryData DomNodeHelper

Type PaymentTypeUtil Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_PaymentTypeUtil_t:CommonStrings
    Field PAYMENTGATEWAYFILEPATHSTRING_PaymentTypeUtil:String
    Field SHIPPINGMETHODSFILENAME_PaymentTypeUtil:String
    Field defaultName_PaymentTypeUtil:String
    Field paymentTypeVector_PaymentTypeUtil:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PaymentTypeUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_PaymentTypeUtil_t = CommonStrings_S.getInstance()
        Self.SHIPPINGMETHODSFILENAME_PaymentTypeUtil = "paymentGatewayTypes.xml"
        Self.defaultName_PaymentTypeUtil = Null
        Self.paymentTypeVector_PaymentTypeUtil = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_PaymentTypeUtil:PaymentTypeUtil()
        Self.jfields_PaymentTypeUtil()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local sep:String = AbPathData_S.getInstance().SEPARATOR
        stringBuffer.append(sep)
        stringBuffer.append("generic")
        stringBuffer.append(sep)
        stringBuffer.append("user")
        stringBuffer.append(sep)
        stringBuffer.append("commerce")
        stringBuffer.append(sep)
        stringBuffer.append("money")
        stringBuffer.append(sep)
        stringBuffer.append("payment")
        stringBuffer.append(sep)
        stringBuffer.append("gateway")
        stringBuffer.append(sep)
        Self.PAYMENTGATEWAYFILEPATHSTRING_PaymentTypeUtil = stringBuffer.toString()
        Return Self
    End Method
    

    Method add(paymentType_l:PaymentType)
        Self.paymentTypeVector_PaymentTypeUtil.add(paymentType_l)
    End Method
    

    Method get:PaymentType(paymentTypeString:String)
        Local size:Int = Self.paymentTypeVector_PaymentTypeUtil.size()
        If 1 Then
            Local i:Int = 0
            #jl1
            While i < size
            Local paymentType_l:PaymentType = PaymentType(Self.paymentTypeVector_PaymentTypeUtil.get(i))
            If (paymentType_l.getBasicPaymentType().getName()).Compare(paymentTypeString) = 0 Then
                Return paymentType_l
            End If
                i :+ 1
            Wend
        End If
        Throw New Exception.jinit_Exception("Unknown PaymentType: " + paymentTypeString)
    End Method
    

    Method initDefault(storeName:String)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PAYMENT) Then
            Self.logUtil_t.putF("initDefault Payment: " + Self.defaultName_PaymentTypeUtil, Self, "initDefault")
        End If
        If StringValidationUtil_S.getInstance().isEmpty(Self.defaultName_PaymentTypeUtil) Then
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append(URLGLOBALS_S.getMainPath())
            stringBuffer.append(FREEBLISKET_PATH_GLOBALS_S.getInstance().XSLPATH)
            stringBuffer.append(storeName)
            stringBuffer.append(AbPathData_S.getInstance().SEPARATOR)
            stringBuffer.append(Self.PAYMENTGATEWAYFILEPATHSTRING_PaymentTypeUtil)
            Local abPath_l:AbPath = AbPath(New AbPath.jinit_AbPath(stringBuffer.toString(), Self.SHIPPINGMETHODSFILENAME_PaymentTypeUtil))
            Local data:String = New CryptFileReader.jinit_CryptFileReader(TransformInfoObjectConfigData_S.getInstance().UNCRYPTED_EXTENSION, TransformInfoObjectConfigData_S.getInstance().ENCRYPTED_EXTENSION).get(abPath_l)
            Local document_l:Document = DomDocumentHelper_S.create(data)
            Local nodeList_l:NodeList = document_l.getElementsByTagName(PaymentGatewaysData_S.jc().NAME)
            If 1 Then
                Local index:Int = 0
                #jl2
                While index < nodeList_l.getLength()
                Local node_l:Node = nodeList_l.item(index)
                Local defaultPaymentGatewayNode:Node = DomSearchHelper_S.getNode(EntryData_S.getInstance().DEFAULT_, node_l.getChildNodes())
                Local defaultPaymentGatewayNodeValue:String = DomNodeHelper_S.getTextNodeValue(defaultPaymentGatewayNode)
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PAYMENT) Then
                    Self.logUtil_t.putF("DefaultPaymentGatewayNodeValue: " + defaultPaymentGatewayNodeValue, Self, "initDefault")
                End If
                If (Not StringValidationUtil_S.getInstance().isEmpty(defaultPaymentGatewayNodeValue)) Then
                    Self.defaultName_PaymentTypeUtil = defaultPaymentGatewayNodeValue
                End If
                    index :+ 1
                Wend
            End If
        End If
    End Method
    

    Method getDefault:PaymentType(storeName:String)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PAYMENT) Then
            Self.logUtil_t.putF(Self.commonStrings_PaymentTypeUtil_t.START, Self, "getDefault")
        End If
        Self.initDefault(storeName)
        If (Not StringValidationUtil_S.getInstance().isEmpty(Self.defaultName_PaymentTypeUtil)) Then
            Return Self.get(Self.defaultName_PaymentTypeUtil)
        End If
        Throw New Exception.jinit_Exception("No Default: " + Self.defaultName_PaymentTypeUtil)
    End Method
    

    Method isContain:Int(paymentType_l:PaymentType)
        Return Self.paymentTypeVector_PaymentTypeUtil.contains(paymentType_l)
    End Method
    

    Method difference:BasicArrayList(a_PaymentTypeVector:BasicArrayList)
        Local diff:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local size:Int = Self.paymentTypeVector_PaymentTypeUtil.size()
        If 1 Then
            Local i:Int = 0
            #jl3
            While i < size
            Local paymentType_l:PaymentType = PaymentType(Self.paymentTypeVector_PaymentTypeUtil.get(i))
            If (Not a_PaymentTypeVector.contains(paymentType_l)) Then
                diff.add(paymentType_l)
            End If
                i :+ 1
            Wend
        End If
        Return diff
    End Method
End Type

Type PaymentTypeUtil_S
    Global jinst:PaymentTypeUtil_S
    Field instance:PaymentTypeUtil

    Function jc:PaymentTypeUtil_S()
        If jinst = Null Then
            jinst = New PaymentTypeUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New PaymentTypeUtil.jinit_PaymentTypeUtil()
    End Method
    
    

    Function getInstance:PaymentTypeUtil()
        Return PaymentTypeUtil_S.jc().instance
    End Function
End Type

