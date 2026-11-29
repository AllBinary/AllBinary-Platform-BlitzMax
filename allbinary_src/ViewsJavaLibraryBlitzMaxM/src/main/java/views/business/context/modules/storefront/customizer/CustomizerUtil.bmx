' Generated Code Do Not Modify
' package views.business.context.modules.storefront.customizer
' juses LogUtil LogConfigTypes LogConfigTypeFactory TransformInfoEntityBuilder TransformInfoEntity TransformInfoHttpInterface TransformInfoInterface Exception BasicArrayList TransformInfoObjectConfigInterface DomDocumentHelper Document XmlDocumentHelper StringMaker TransformInfo DomNodeInterface

Type CustomizerUtil Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CustomizerUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_CustomizerUtil:CustomizerUtil()
        Self.jfields_CustomizerUtil()
        Return Self
    End Method
    

    Method getTransformInfoInterfaceToCustomize:TransformInfoInterface(customizerTransformInfoInterface:TransformInfoInterface, transformInfoInterface_l:TransformInfoInterface)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("View Name: " + customizerTransformInfoInterface.getName(), Self, "getTransformInfoInterfaceToCustomize()")
        End If
        Local transformInfoEntityInterface:TransformInfoEntity = TransformInfoEntityBuilder_S.getInstance()
        Local viewName:String = transformInfoInterface_l.getName()
        Local httpTransformInfoInterface:TransformInfoHttpInterface = TransformInfoHttpInterface(customizerTransformInfoInterface)
        Local customizedTransformInfoInterface:TransformInfoInterface = transformInfoEntityInterface.get(viewName, httpTransformInfoInterface.getPropertiesHashMap(), httpTransformInfoInterface.getPageContext())
        Return customizedTransformInfoInterface
    End Method
    

    Method getTransformInfoObjectConfigComponentNodesToCustomize:BasicArrayList(customizerTransformInfoInterface:TransformInfoInterface, transformInfoInterface_l:TransformInfoInterface)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("View Name: " + customizerTransformInfoInterface.getName(), Self, "getTransformInfoObjectConfigComponentNodesToCustomize()")
        End If
        Local transformInfoEntityInterface:TransformInfoEntity = TransformInfoEntityBuilder_S.getInstance()
        Local viewName:String = transformInfoInterface_l.getName()
        Local httpTransformInfoInterface:TransformInfoHttpInterface = TransformInfoHttpInterface(customizerTransformInfoInterface)
        Local customizedTransformInfoInterface:TransformInfoInterface = transformInfoEntityInterface.get(viewName, httpTransformInfoInterface.getPropertiesHashMap(), httpTransformInfoInterface.getPageContext())
        Return Self.getTransformInfoObjectConfigComponentNodes(customizedTransformInfoInterface)
    End Method
    

    Method getTransformInfoObjectConfigComponentNodes:BasicArrayList(transformInfoInterface_l:TransformInfoInterface)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("View Name: " + transformInfoInterface_l.getName(), Self, "getTransformInfoObjectConfigComponentNodes()")
        End If
        Local transformInfoObjectConfigInterface_l:TransformInfoObjectConfigInterface = transformInfoInterface_l.getObjectConfigInterface()
        Return transformInfoObjectConfigInterface_l.getTransforms()
    End Method
    

    Method getTransformInfoObjectConfigGroupComponentNodes:BasicArrayList(transformInfoInterface_l:TransformInfoInterface)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("View Name: " + transformInfoInterface_l.getName(), Self, "getTransformInfoObjectConfigComponentNodes()")
        End If
        Local transformInfoObjectConfigInterface_l:TransformInfoObjectConfigInterface = transformInfoInterface_l.getObjectConfigInterface()
        Return transformInfoObjectConfigInterface_l.getGroupTransforms()
    End Method
    

    Method insert(transformInfoInterface_l:TransformInfoInterface, domNodeInterface_l:DomNodeInterface)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("View Name: " + transformInfoInterface_l.getName(), Self, "insert()")
        End If
        Local transformInfoEntityInterface:TransformInfoEntity = TransformInfoEntityBuilder_S.getInstance()
        Local allViewsToBeModified:BasicArrayList = Self.getTransformInfoObjectConfigGroupComponentNodes(transformInfoInterface_l)
        Local document_l:Document = DomDocumentHelper_S.create()
        document_l.appendChild(domNodeInterface_l.toXmlNode(document_l))
        Local documentString:String = XmlDocumentHelper_S.toString(document_l)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            stringBuffer.append("Total Views For Modification: ")
            stringBuffer.appendint(allViewsToBeModified.size())
            stringBuffer.append(" New Xml/Data: ")
            stringBuffer.append(documentString)
            Self.logUtil_t.putF(stringBuffer.toString(), Self, "insert()")
        End If
        transformInfoInterface_l.setData(documentString)
        Local size:Int = allViewsToBeModified.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local transformInfo_l:TransformInfo = TransformInfo(allViewsToBeModified.get(index))
            Local viewNameOfViewToBeModified:String = transformInfo_l.getName()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                stringBuffer.delete_(0, stringBuffer.length())
                stringBuffer.append(transformInfoInterface_l.getName())
                stringBuffer.append(" is modifying view: ")
                stringBuffer.append(viewNameOfViewToBeModified)
                Self.logUtil_t.putF(stringBuffer.toString(), Self, "insert()")
            End If
            Local httpTransformInfoInterface:TransformInfoHttpInterface = TransformInfoHttpInterface(transformInfoInterface_l)
            Local specifiedTransformInfoInterface:TransformInfoInterface = transformInfoEntityInterface.get(viewNameOfViewToBeModified, httpTransformInfoInterface.getPropertiesHashMap(), httpTransformInfoInterface.getPageContext())
            If specifiedTransformInfoInterface = Null Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    stringBuffer.delete_(0, stringBuffer.length())
                    stringBuffer.append(transformInfoInterface_l.getName())
                    stringBuffer.append(" is unable to add data to view: ")
                    stringBuffer.append(viewNameOfViewToBeModified)
                    stringBuffer.append(" since it does not exist")
                    Self.logUtil_t.putF(stringBuffer.toString(), Self, "insert()")
                End If
            Else
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Self.logUtil_t.putF((transformInfoInterface_l.getName() + " is adding data to view: ") + viewNameOfViewToBeModified, Self, "insert()")
                End If
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    stringBuffer.delete_(0, stringBuffer.length())
                    stringBuffer.append(viewNameOfViewToBeModified)
                    stringBuffer.append(" is changing data in ")
                    stringBuffer.append(specifiedTransformInfoInterface.getDataFilePath().toString())
                    stringBuffer.append(" to the following data:~n")
                    stringBuffer.append(documentString)
                    Self.logUtil_t.putF(stringBuffer.toString(), Self, "insert()")
                End If
                Self.write(specifiedTransformInfoInterface, documentString)
            End If
                index :+ 1
            Wend
        End If
    End Method
    

    Method write(specifiedTransformInfoInterface:TransformInfoInterface, documentString:String)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("View Name: " + specifiedTransformInfoInterface.getName(), Self, "write()")
        End If
        Local transformInfoEntityInterface:TransformInfoEntity = TransformInfoEntityBuilder_S.getInstance()
        specifiedTransformInfoInterface.setData(documentString)
        transformInfoEntityInterface.update(specifiedTransformInfoInterface.toHashMap())
    End Method
    

    Method getViewDataForComponentsInObjectConfig:Document(transformInfoInterface_l:TransformInfoInterface)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("View Name: " + transformInfoInterface_l.getName(), Self, "getViewDataForComponentsInObjectConfig()")
        End If
        Local transformInfoObjectConfigInterface_l:TransformInfoObjectConfigInterface = transformInfoInterface_l.getObjectConfigInterface()
        Local allViewsToBeModified:BasicArrayList = transformInfoObjectConfigInterface_l.getGroupTransforms()
        Local transformInfoEntityInterface:TransformInfoEntity = TransformInfoEntityBuilder_S.getInstance()
        Local size:Int = allViewsToBeModified.size()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            Local nextTransformInfoInterface:TransformInfo = TransformInfo(allViewsToBeModified.get(index))
            Local viewNameOfViewToBeModified:String = nextTransformInfoInterface.getName()
            Local httpTransformInfoInterface:TransformInfoHttpInterface = TransformInfoHttpInterface(transformInfoInterface_l)
            Local specifiedTransformInfoInterface:TransformInfoInterface = transformInfoEntityInterface.get(viewNameOfViewToBeModified, httpTransformInfoInterface.getPropertiesHashMap(), httpTransformInfoInterface.getPageContext())
            Return specifiedTransformInfoInterface.getDataDocument()
                index :+ 1
            Wend
        End If
        Throw New Exception.jinit_Exception("No Components Specified in ObjectConfig")
    End Method
End Type

Type CustomizerUtil_S
    Global jinst:CustomizerUtil_S
    Field instance:CustomizerUtil

    Function jc:CustomizerUtil_S()
        If jinst = Null Then
            jinst = New CustomizerUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New CustomizerUtil.jinit_CustomizerUtil()
    End Method
    

    Function getInstance:CustomizerUtil()
        Return CustomizerUtil_S.jc().instance
    End Function
End Type

