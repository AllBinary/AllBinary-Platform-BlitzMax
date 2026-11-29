' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.shipping
' juses ShippingInterface StringMaker AbPathData Document BasicArrayList URLGLOBALS FREEBLISKET_PATH_GLOBALS AbPath CryptFileReader TransformInfoObjectConfigData DomDocumentHelper BasicArrayListD ShippingMethodsData NodeList Node DomSearchHelper ShippingMethodData DynamicObjectData DomNodeHelper AbeFactory BasicWeightShippingModuleView NoShippingModuleView AbeClientInformationInterface StoreFrontInterface Exception

Type ShippingMethodsFactory Extends JObject
    Field defaultShippingMethodInterface_ShippingMethodsFactory:ShippingInterface
    Field document_ShippingMethodsFactory_t:Document
    Field shippingVector_ShippingMethodsFactory:BasicArrayList
    

    Method jinit_ShippingMethodsFactory:ShippingMethodsFactory(abeClientInformation:AbeClientInformationInterface, storeFrontInterface_l:StoreFrontInterface)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local sep:String = AbPathData_S.getInstance().SEPARATOR
        stringBuffer.append(URLGLOBALS_S.getMainPath())
        stringBuffer.append(FREEBLISKET_PATH_GLOBALS_S.getInstance().XSLPATH)
        stringBuffer.append(storeFrontInterface_l.getName())
        stringBuffer.append(sep)
        stringBuffer.append(ShippingMethodsFactory_S.jc().SHIPPINGMETHODSFILEPATHSTRING)
        Local abPath_l:AbPath = AbPath(New AbPath.jinit_AbPath(stringBuffer.toString(), ShippingMethodsFactory_S.jc().SHIPPINGMETHODSFILENAME))
        Local data:String = New CryptFileReader.jinit_CryptFileReader(TransformInfoObjectConfigData_S.getInstance().UNCRYPTED_EXTENSION, TransformInfoObjectConfigData_S.getInstance().ENCRYPTED_EXTENSION).get(abPath_l)
        Self.document_ShippingMethodsFactory_t = DomDocumentHelper_S.create(data)
        Self.shippingVector_ShippingMethodsFactory = New BasicArrayListD.jinit_BasicArrayListD()
        Local nodeList_l:NodeList = Self.document_ShippingMethodsFactory_t.getElementsByTagName(ShippingMethodsData_S.jc().NAME)
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < nodeList_l.getLength()
            Local node_l:Node = nodeList_l.item(index)
            Local shippingMethodNodeChildren:NodeList = node_l.getChildNodes()
            Local shippingMethodNameNode:Node = DomSearchHelper_S.getNode(ShippingMethodData_S.jc().NAME, shippingMethodNodeChildren)
            Local classNameNode:Node = DomSearchHelper_S.getNode(DynamicObjectData_S.jc().NAME, shippingMethodNameNode.getChildNodes())
            Local shippingMethodClassName:String = DomNodeHelper_S.getTextNodeValue(classNameNode)
            Local shippingMethodInterface:ShippingInterface = ShippingInterface(AbeFactory_S.getInstance().getInstance(abeClientInformation, shippingMethodClassName))
            Self.shippingVector_ShippingMethodsFactory.add(shippingMethodInterface)
            Local defaultShippingMethodNameNode:Node = DomSearchHelper_S.getNode(ShippingMethodData_S.jc().DEFAULT_, shippingMethodNameNode.getChildNodes())
            Local defaultShippingMethodNameNodeValue:String = DomNodeHelper_S.getTextNodeValue(defaultShippingMethodNameNode)
            If (defaultShippingMethodNameNodeValue <> Null) And ((defaultShippingMethodNameNodeValue).Compare(ShippingMethodData_S.jc().DEFAULT_) = 0) Then
                Self.defaultShippingMethodInterface_ShippingMethodsFactory = shippingMethodInterface
            End If
                index :+ 1
            Wend
        End If
        If Self.shippingVector_ShippingMethodsFactory.size() < 1 Then
            Self.defaultShippingMethodInterface_ShippingMethodsFactory = New BasicWeightShippingModuleView.jinit_BasicWeightShippingModuleView()
            Self.shippingVector_ShippingMethodsFactory.add(Self.defaultShippingMethodInterface_ShippingMethodsFactory)
            Self.shippingVector_ShippingMethodsFactory.add(New NoShippingModuleView.jinit_NoShippingModuleView())
        End If
        Return Self
    End Method
    

    Method getInstance:BasicArrayList()
        Return Self.shippingVector_ShippingMethodsFactory
    End Method
    

    Method getDefaultInstance:ShippingInterface()
        Return Self.defaultShippingMethodInterface_ShippingMethodsFactory
    End Method
End Type

Type ShippingMethodsFactory_S
    Global jinst:ShippingMethodsFactory_S
    Field SHIPPINGMETHODSFILEPATHSTRING:String
    Field SHIPPINGMETHODSFILENAME:String

    Function jc:ShippingMethodsFactory_S()
        If jinst = Null Then
            jinst = New ShippingMethodsFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local sep:String = AbPathData_S.getInstance().SEPARATOR
        stringBuffer.append(sep)
        stringBuffer.append("generic")
        stringBuffer.append(sep)
        stringBuffer.append("shipping")
        stringBuffer.append(sep)
        ShippingMethodsFactory_S.jc().SHIPPINGMETHODSFILEPATHSTRING = stringBuffer.toString()
        Self.SHIPPINGMETHODSFILENAME = "shippingMethods.xml"
    End Method
    
End Type

