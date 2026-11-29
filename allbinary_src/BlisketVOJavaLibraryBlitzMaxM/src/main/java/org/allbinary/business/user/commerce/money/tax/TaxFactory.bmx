' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.tax
' juses LogUtil CommonStrings StringMaker URLGLOBALS FREEBLISKET_PATH_GLOBALS AbPathData AbPath TransformInfoObjectConfigData CryptFileReader DomDocumentHelper Document TaxData NodeList Node LogConfigTypes LogConfigTypeFactory DomSearchHelper DynamicObjectData DomNodeHelper AbeFactory TaxModuleInterface SimpleStateTaxModule AbeClientInformationInterface StoreFrontInterface Exception

Type TaxFactory Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field TAXATIONFILENAME_TaxFactory:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TaxFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.TAXATIONFILENAME_TaxFactory = "taxationMethod.xml"
    End Method
    

    Method jinit_TaxFactory:TaxFactory()
        Self.jfields_TaxFactory()
        Return Self
    End Method
    

    Method getInstance:TaxModuleInterface(abeClientInformation:AbeClientInformationInterface, storeFrontInterface_l:StoreFrontInterface)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(URLGLOBALS_S.getMainPath())
        stringBuffer.append(FREEBLISKET_PATH_GLOBALS_S.getInstance().XSLPATH)
        stringBuffer.append(storeFrontInterface_l.getName())
        stringBuffer.append(AbPathData_S.getInstance().SEPARATOR)
        stringBuffer.append("generic")
        stringBuffer.append(AbPathData_S.getInstance().SEPARATOR)
        stringBuffer.append("taxes")
        stringBuffer.append(AbPathData_S.getInstance().SEPARATOR)
        Local abPath_l:AbPath = New AbPath.jinit_AbPath(stringBuffer.toString(), Self.TAXATIONFILENAME_TaxFactory)
        Local transformInfoObjectConfigData_l:TransformInfoObjectConfigData = TransformInfoObjectConfigData_S.getInstance()
        Local data:String = New CryptFileReader.jinit_CryptFileReader(transformInfoObjectConfigData_l.UNCRYPTED_EXTENSION, transformInfoObjectConfigData_l.ENCRYPTED_EXTENSION).get(abPath_l)
        Local document_l:Document = DomDocumentHelper_S.create(data)
        Local taxNameNodeList:NodeList = document_l.getElementsByTagName(TaxData_S.jc().NAME)
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < taxNameNodeList.getLength()
            Local node_l:Node = taxNameNodeList.item(index)
            Local nodeList_l:NodeList = node_l.getChildNodes()
            If nodeList_l <> Null Then
                Local classNameNode:Node = DomSearchHelper_S.getNode(DynamicObjectData_S.jc().NAME, nodeList_l)
                If classNameNode <> Null Then
                    Local className:String = DomNodeHelper_S.getTextNodeValue(classNameNode)
                    Return TaxModuleInterface(AbeFactory_S.getInstance().getInstance(abeClientInformation, className))
                Else
                    If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAX) Then
                        Self.logUtil_t.putF("Class Node Null", Self, Self.commonStrings_t.GET_INSTANCE)
                    End If
                End If
            Else
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAX) Then
                    Self.logUtil_t.putF("Tax Name Node Node Children", Self, Self.commonStrings_t.GET_INSTANCE)
                End If
            End If
                index :+ 1
            Wend
        End If
        Return TaxModuleInterface(New SimpleStateTaxModule.jinit_SimpleStateTaxModule())
    End Method
End Type

Type TaxFactory_S
    Global jinst:TaxFactory_S
    Field instance:TaxFactory

    Function jc:TaxFactory_S()
        If jinst = Null Then
            jinst = New TaxFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TaxFactory.jinit_TaxFactory()
    End Method
    

    Function getInstance:TaxFactory()
        Return TaxFactory_S.jc().instance
    End Function
End Type

