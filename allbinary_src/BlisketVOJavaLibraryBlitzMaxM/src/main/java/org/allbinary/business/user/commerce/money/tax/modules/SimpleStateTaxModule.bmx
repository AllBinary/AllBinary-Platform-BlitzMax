' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.tax.modules
' juses TaxModuleInterface LogUtil CommonStrings StreetAddress StoreFrontInterface CommonPhoneStrings Document AbPath URLGLOBALS FREEBLISKET_PATH_GLOBALS CryptFileReader TransformInfoObjectConfigData DomDocumentHelper LogConfigTypes LogConfigTypeFactory XmlDocumentHelper TaxData NodeList Node DomSearchHelper StreetAddressData StringValidationUtil DomNodeHelper JFloat Exception StringMaker JBoolean

Type SimpleStateTaxModule Extends JObject Implements TaxModuleInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field streetAddress_SimpleStateTaxModule_t:StreetAddress
    Field storeFrontInterface_SimpleStateTaxModule_t:StoreFrontInterface
    Field ALL_SimpleStateTaxModule:String
    Field STATETAXPATH_SimpleStateTaxModule:String
    Field STATETAXFILE_SimpleStateTaxModule:String
    Field document_SimpleStateTaxModule_t:Document

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SimpleStateTaxModule()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.ALL_SimpleStateTaxModule = CommonPhoneStrings_S.getInstance().STAR
        Self.STATETAXPATH_SimpleStateTaxModule = "/generic/taxes/"
        Self.STATETAXFILE_SimpleStateTaxModule = "stateTaxation.xml"
    End Method
    

    Method jinit_SimpleStateTaxModule:SimpleStateTaxModule()
        Self.jfields_SimpleStateTaxModule()
        Return Self
    End Method
    

    Method getTaxRate:JFloat(streetAddress_l:StreetAddress, storeFrontInterface_l:StoreFrontInterface)
        Self.streetAddress_SimpleStateTaxModule_t = streetAddress_l
        Self.storeFrontInterface_SimpleStateTaxModule_t = storeFrontInterface_l
        Local fileAbPath:AbPath = New AbPath.jinit_AbPath(((URLGLOBALS_S.getMainPath() + FREEBLISKET_PATH_GLOBALS_S.getInstance().XSLPATH) + Self.storeFrontInterface_SimpleStateTaxModule_t.getName()) + Self.STATETAXPATH_SimpleStateTaxModule, Self.STATETAXFILE_SimpleStateTaxModule)
        Local data:String = New CryptFileReader.jinit_CryptFileReader(TransformInfoObjectConfigData_S.getInstance().UNCRYPTED_EXTENSION, TransformInfoObjectConfigData_S.getInstance().ENCRYPTED_EXTENSION).get(fileAbPath)
        Self.document_SimpleStateTaxModule_t = DomDocumentHelper_S.create(data)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAX) Then
            Self.logUtil_t.putF("Tax Doc: " + XmlDocumentHelper_S.toString(Self.document_SimpleStateTaxModule_t), Self, "getTaxRate")
        End If
        Local state:String = Self.streetAddress_SimpleStateTaxModule_t.getState()
        Local country:String = Self.streetAddress_SimpleStateTaxModule_t.getCountry()
        state = (state).ToUpper()
        Local nodeList_l:NodeList = Self.document_SimpleStateTaxModule_t.getElementsByTagName(TaxData_S.jc().NAME)
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < nodeList_l.getLength()
            Local node_l:Node = nodeList_l.item(index)
            Local taxNodeChildren:NodeList = node_l.getChildNodes()
            Local streetAddressNode:Node = DomSearchHelper_S.getNode(StreetAddressData_S.jc().NAME, taxNodeChildren)
            Local taxableStreetAddress:StreetAddress = New StreetAddress.jinit_StreetAddress(streetAddressNode)
            Local stringValidationUtil_l:StringValidationUtil = StringValidationUtil_S.getInstance()
            If ((Not stringValidationUtil_l.isEmpty(country)) And (Not stringValidationUtil_l.isEmpty(taxableStreetAddress.getCountry()))) And ((country).Compare(taxableStreetAddress.getCountry()) = 0) Then
                If ((state <> Null) And (taxableStreetAddress.getState() <> Null)) And ((state).Compare(taxableStreetAddress.getState()) = 0) Then
                    Local rateNode:Node = DomSearchHelper_S.getNode(TaxData_S.jc().RATE, taxNodeChildren)
                    Local taxRate:String = DomNodeHelper_S.getTextNodeValue(rateNode)
                    Local taxRateFloat:JFloat = New JFloat.jinit_JFloat(Double(New JFloat.jinit_JFloat(taxRate).floatValue()) * 0.01:Double)
                    Return taxRateFloat
                End If
            End If
                index :+ 1
            Wend
        End If
        Return New JFloat.jinit_JFloat(0)
    End Method
    

    Method isValid:JBoolean(streetAddress_l:StreetAddress, storeFrontInterface_l:StoreFrontInterface)
        Try
            Self.streetAddress_SimpleStateTaxModule_t = streetAddress_l
            Self.storeFrontInterface_SimpleStateTaxModule_t = storeFrontInterface_l
            Local fileAbPath:AbPath = New AbPath.jinit_AbPath(((URLGLOBALS_S.getMainPath() + FREEBLISKET_PATH_GLOBALS_S.getInstance().XSLPATH) + Self.storeFrontInterface_SimpleStateTaxModule_t.getName()) + Self.STATETAXPATH_SimpleStateTaxModule, Self.STATETAXFILE_SimpleStateTaxModule)
            Local data:String = New CryptFileReader.jinit_CryptFileReader(TransformInfoObjectConfigData_S.getInstance().UNCRYPTED_EXTENSION, TransformInfoObjectConfigData_S.getInstance().ENCRYPTED_EXTENSION).get(fileAbPath)
            Self.document_SimpleStateTaxModule_t = DomDocumentHelper_S.create(data)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAX) Then
                Self.logUtil_t.putF("Tax Doc: " + XmlDocumentHelper_S.toString(Self.document_SimpleStateTaxModule_t), Self, Self.commonStrings_t.IS_VALID)
            End If
            Local country:String = Self.streetAddress_SimpleStateTaxModule_t.getCountry()
            Local rootNode:Node = Self.document_SimpleStateTaxModule_t.getElementsByTagName(TransformInfoObjectConfigData_S.getInstance().NAME).item(0)
            Local nodeList_l:NodeList = Self.document_SimpleStateTaxModule_t.getElementsByTagName(TaxData_S.jc().NAME)
            If 1 Then
                Local index:Int = 0
                #jl2
                While index < nodeList_l.getLength()
                Local node_l:Node = nodeList_l.item(index)
                Local taxNodeChildren:NodeList = node_l.getChildNodes()
                Local streetAddressNode:Node = DomSearchHelper_S.getNode(StreetAddressData_S.jc().NAME, taxNodeChildren)
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAX) Then
                    Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                    stringBuffer.append("StreetAddress Node: ")
                    stringBuffer.append(streetAddressNode.getNodeName())
                    stringBuffer.append(" Value: ")
                    stringBuffer.append(streetAddressNode.getNodeValue())
                    stringBuffer.append(" Number Of Children: ")
                    stringBuffer.appendint(Int(streetAddressNode.getChildNodes().getLength()))
                    Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.commonStrings_t.IS_VALID)
                End If
                Local taxableStreetAddress:StreetAddress = New StreetAddress.jinit_StreetAddress(streetAddressNode)
                Local stringValidationUtil_l:StringValidationUtil = StringValidationUtil_S.getInstance()
                If ((Not stringValidationUtil_l.isEmpty(country)) And (Not stringValidationUtil_l.isEmpty(taxableStreetAddress.getCountry()))) And ((taxableStreetAddress.getCountry()).Compare(Self.ALL_SimpleStateTaxModule) = 0) Then
                    Return JBoolean_S.jc().TRUE_
                End If
                If ((Not stringValidationUtil_l.isEmpty(country)) And (Not stringValidationUtil_l.isEmpty(taxableStreetAddress.getCountry()))) And ((country).Compare(taxableStreetAddress.getCountry()) = 0) Then
                    Local state:String = Self.streetAddress_SimpleStateTaxModule_t.getState()
                    If state <> Null Then
                        Return JBoolean_S.jc().TRUE_
                    End If
                End If
                    index :+ 1
                Wend
            End If
            Return JBoolean_S.jc().FALSE_
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put("Failed to validate", Self, Self.commonStrings_t.IS_VALID, e)
            End If
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
End Type

Type SimpleStateTaxModule_S
    Global jinst:SimpleStateTaxModule_S

    Function jc:SimpleStateTaxModule_S()
        If jinst = Null Then
            jinst = New SimpleStateTaxModule_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

