' Generated Code Do Not Modify
' package org.allbinary.logic.communication.http.request
' juses RequestParams LogUtil LogConfigTypes LogConfigTypeFactory HttpServletRequest PageContext Node Set ModDomHelper Document HashMap Exception DomData NameSpaceRequestParamData NameSpaceRequestParam DomSearchHelper XmlDocumentHelper StringMaker StringUtil DomNodeHelper BasicArrayList CommonSeps DomDocumentHelper StdUtil

Type NameSpaceRequestParams Extends RequestParams
    ' logUtil is the field of RequestParams

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_NameSpaceRequestParams()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_NameSpaceRequestParams:NameSpaceRequestParams()
        Self.jinit_RequestParams()
        Self.jfields_NameSpaceRequestParams()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
            Self.logUtil_t.putF("Constructing empty", Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Return Self
    End Method
    

    Method jinit_NameSpaceRequestParams:NameSpaceRequestParams(httpServletRequest_l:HttpServletRequest)
        Self.jinit_RequestParams(httpServletRequest_l)
        Self.jfields_NameSpaceRequestParams()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
            Self.logUtil_t.putF("Constructing from HttpServletRequest", Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Return Self
    End Method
    

    Method jinit_NameSpaceRequestParams:NameSpaceRequestParams(pageContext_l:PageContext)
        Self.jinit_RequestParams(pageContext_l)
        Self.jfields_NameSpaceRequestParams()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
            Self.logUtil_t.putF("Constructing from PageContext", Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Return Self
    End Method
    

    Method createPackageNode:Node(document_l:Document, packageName:String, packagePropertiesHashMap:HashMap)
        Local node_l:Node = document_l.createElement(packageName)
        Local propertyKeySet:Set = packagePropertiesHashMap.keySet()
        Local propertyKeySetArray:Object[] = propertyKeySet.toArray()
        Local size:Int = propertyKeySetArray.Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local propertyName:String = String(propertyKeySetArray[index])
            Local propertyValue:String = String(packagePropertiesHashMap.get(propertyName))
            Local propertyNode:Node = ModDomHelper_S.createTextNode(document_l, propertyName, propertyValue)
            node_l.appendChild(propertyNode)
                index :+ 1
            Wend
        End If
        Return node_l
    End Method
    

    Method createPackageMultiNode:Node(document_l:Document, nameSpaceRequestParam_l:NameSpaceRequestParam, packageName:String, packagePropertiesHashMap:HashMap)
        Local beginIndex:Int = JR.indexOf(packageName, Chr(Asc("[")))
        Local indexValue:String = (packageName)[beginIndex + 1..(packageName).Length - 1]
        Local multiElementPackage:String = (packageName)[0..beginIndex]
        Local selectedValue:String = nameSpaceRequestParam_l.getValue()
        Local propertyValue:String = String(packagePropertiesHashMap.get(DomData_S.jc().VALUE))
        If (propertyValue).Compare(NameSpaceRequestParamData_S.jc().VALUE) <> 0 Then
            selectedValue = propertyValue
        End If
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
            Self.logUtil_t.putF((((("~nAppending Multinode Element: " + multiElementPackage) + "[") + indexValue) + "] ") + selectedValue, Self, "createPackageMultiNode")
        End If
        Local nextNode:Node = ModDomHelper_S.createNameValueNodes(document_l, multiElementPackage, selectedValue)
        Local indexNode:Node = ModDomHelper_S.createTextNode(document_l, DomData_S.jc().INDEX, indexValue)
        nextNode.appendChild(indexNode)
        Return nextNode
    End Method
    

    Method getRootNode:Node(rootElementPackage:String, packagePropertiesHashMap:HashMap, document_l:Document)
        Local rootNode:Node = DomSearchHelper_S.getNodeNoThrow(rootElementPackage, document_l.getChildNodes())
        If rootNode = Null Then
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
                Self.logUtil_t.putF(((("~nAppending Document Root: " + "~nElementName: ") + rootElementPackage) + "~nProperties: ") + packagePropertiesHashMap.toString(), Self, "getRootNode")
            End If
            Local node_l:Node = Self.createPackageNode(document_l, rootElementPackage, packagePropertiesHashMap)
            document_l.appendChild(node_l)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
                Self.logUtil_t.putF("~nAppended Document Created: " + XmlDocumentHelper_S.toString(document_l), Self, "getRootNode")
            End If
            Return node_l
        Else
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
                Self.logUtil_t.putF("~nUsing Existing Root Node", Self, "getRootNode")
            End If
            Return rootNode
        End If
        Return Null
    End Method
    

    Method addNewProperties:Node(document_l:Document, node_l:Node, nextPackagePropertiesHashMap:HashMap)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("~nAdding Any New Properties: ").append(nextPackagePropertiesHashMap.toString()).append("~nto node: ").append(node_l.getNodeName()).toString(), Self, "addNewProperties")
        End If
        Local propertyNameSet:Set = nextPackagePropertiesHashMap.keySet()
        Local propertyNameSetArray:Object[] = propertyNameSet.toArray()
        Local size:Int = propertyNameSetArray.Length
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            Local nextPropertyName:String = String(propertyNameSetArray[index])
            Local propertyValue:String = StringUtil_S.getInstance().getNonNull(String(nextPackagePropertiesHashMap.get(nextPropertyName)))
            Local valueNode:Node = DomSearchHelper_S.getNodeNoThrow(nextPropertyName, node_l.getChildNodes())
            If valueNode <> Null Then
                Local existingElementNodeTextNodeValue:String = DomNodeHelper_S.getTextNodeValue(valueNode)
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
                    Self.logUtil_t.putF(((((((("~nIf property: ~q" + nextPropertyName) + " is the same as:~n") + "Node: ") + JR.str(node_l.getNodeName())) + " then: ") + propertyValue) + "==") + existingElementNodeTextNodeValue, Self, "addNewProperties")
                End If
                If (propertyValue).Compare(existingElementNodeTextNodeValue) <> 0 Then
                    If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
                        Self.logUtil_t.putF("At least one Property from NameSpaceRequest Package was different from Node", Self, "addNewProperties")
                    End If
                    Throw New Exception.jinit_Exception("Property Modifications Should Not Occur")
                End If
            Else
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
                    Self.logUtil_t.putF((("Adding a new Property: " + nextPropertyName) + "=") + propertyValue, Self, "addNewProperties")
                End If
                Local newPropertyNode:Node = ModDomHelper_S.createTextNode(document_l, nextPropertyName, propertyValue)
                node_l.appendChild(newPropertyNode)
            End If
                index :+ 1
            Wend
        End If
        Return node_l
    End Method
    

    Method isElementValueTextNodeEqual:Int(nextPackagePropertiesHashMap:HashMap, node_l:Node)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
            Self.logUtil_t.putF((("~nComparing the value property in: " + nextPackagePropertiesHashMap.toString()) + "~nto node child leaves of node: ") + JR.str(node_l.getNodeName()), Self, "isElementValueTextNodeEqual")
        End If
        Local propertyValue:String = String(nextPackagePropertiesHashMap.get(DomData_S.jc().VALUE))
        Local valueNode:Node = DomSearchHelper_S.getNodeNoThrow(DomData_S.jc().VALUE, node_l.getChildNodes())
        If valueNode <> Null Then
            Local existingElementNodeTextNodeValue:String = DomNodeHelper_S.getTextNodeValue(valueNode)
            If (propertyValue).Compare(existingElementNodeTextNodeValue) = 0 Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
                    Self.logUtil_t.putF("Value Node is the same", Self, "isElementValueTextNodeEqual")
                End If
                Return True
            End If
        Else
            Return True
        End If
        Return False
    End Method
    

    Method isElementValueTextNodeUnique:Int(nextPackagePropertiesHashMap:HashMap, elementNodeVector:BasicArrayList)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
            Self.logUtil_t.putF(("~nComparing Properties of: " + String(elementNodeVector.size())) + " Nodes", Self, "isElementValueTextNodeUnique")
        End If
        Local size:Int = elementNodeVector.size()
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < size
            Local existingElementNode:Node = Node(elementNodeVector.get(index))
            If Self.isElementValueTextNodeEqual(nextPackagePropertiesHashMap, existingElementNode) Then
                Return index
            End If
                index :+ 1
            Wend
        End If
        Return -1
    End Method
    

    Method addChildren:Document(document_l:Document, rootNode:Node, nameSpaceRequestParam_l:NameSpaceRequestParam)
        Local node_l:Node = rootNode
        Local packageVector:BasicArrayList = nameSpaceRequestParam_l.getPackages()
        Local size:Int = packageVector.size()
        If 1 Then
            Local index:Int = 1
            #jl4
            While index < size
            Local nextPackageName:String = String(packageVector.get(index))
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
                Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("~nTrying to Add Child to Node: ").append(node_l.getNodeName()).append("~nwith new PackageName: ").append(nextPackageName).toString(), Self, "addChildren")
            End If
            Local nextPackagePropertiesHashMap:HashMap = nameSpaceRequestParam_l.getPackageProperties(index)
            Local elementNodeVector:BasicArrayList = DomSearchHelper_S.getAllNodesNoThrow(nextPackageName, node_l.getChildNodes())
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
                Self.logUtil_t.putF(("~nDocument Contains " + String(elementNodeVector.size())) + " Node(s) With Same Name", Self, "addChildren")
            End If
            Local isElementValueTextNodeUniqueIndex:Int = Self.isElementValueTextNodeUnique(nextPackagePropertiesHashMap, elementNodeVector)
            If ((elementNodeVector.size() = 0) Or (isElementValueTextNodeUniqueIndex = -1)) And (Not (nextPackageName).EndsWith(CommonSeps_S.getInstance().BRACKET_CLOSE)) Then
                Local nextNode:Node = Self.createPackageNode(document_l, nextPackageName, nextPackagePropertiesHashMap)
                node_l.appendChild(nextNode)
                node_l = nextNode
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
                    Self.logUtil_t.putF("~nAppended Package: " + JR.str(node_l.getNodeName()), Self, "addChildren")
                    Self.logUtil_t.putF("~nAppended Document Created: " + XmlDocumentHelper_S.toString(document_l), Self, "addChildren")
                End If
            ElseIf (nextPackageName).EndsWith(CommonSeps_S.getInstance().BRACKET_CLOSE) Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
                    Self.logUtil_t.putF("Package is MultiNode: just append", Self, "addChildren")
                End If
                Local nextNode:Node = Self.createPackageMultiNode(document_l, nameSpaceRequestParam_l, nextPackageName, nextPackagePropertiesHashMap)
                node_l.appendChild(nextNode)
                node_l = nextNode
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
                    Self.logUtil_t.putF("~nAppended Multinode Element: " + XmlDocumentHelper_S.toString(document_l), Self, "addChildren")
                End If
            Else
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
                    Self.logUtil_t.putF("Value Node already exists: Now compare (properties to leaf nodes)", Self, "addChildren")
                End If
                Local nodeNameDuplicateNode:Node = Node(elementNodeVector.get(isElementValueTextNodeUniqueIndex))
                node_l = Self.addNewProperties(document_l, nodeNameDuplicateNode, nextPackagePropertiesHashMap)
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
                    Self.logUtil_t.putF("~nDuplicate Node Found: Moving to next child ^", Self, "addChildre")
                End If
            End If
                index :+ 1
            Wend
        End If
        Return document_l
    End Method
    

    Method addNameSpace:Document(key:String, value:String, document_l:Document)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("NameSpace key: ").append(key).append(" Value: ").append(value).toString(), Self, "addNameSpace")
        End If
        Local nameSpaceRequestParam_l:NameSpaceRequestParam = New NameSpaceRequestParam.jinit_NameSpaceRequestParam(key, value)
        Local packageVector:BasicArrayList = nameSpaceRequestParam_l.getPackages()
        Local size:Int = packageVector.size()
        If 1 Then
            Local index:Int = 0
            #jl5
            While index < size
            Local packageName:String = String(packageVector.get(index))
            Local packagePropertiesHashMap:HashMap = nameSpaceRequestParam_l.getPackageProperties(packageVector.indexOf(packageName))
            Local rootNode:Node = Self.getRootNode(packageName, packagePropertiesHashMap, document_l)
            If index < (size - 1) Then
                Return Self.addChildren(document_l, Node(rootNode), nameSpaceRequestParam_l)
            End If
                index :+ 1
            Wend
        End If
        Return document_l
    End Method
    

    Method toHashMap:HashMap()
        Local document_l:Document = DomDocumentHelper_S.create()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        Local keys:Set = Self.getMap().keySet()
        Local keyArray:Object[] = keys.toArray()
        Local keySize:Int = keyArray.Length
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
            Self.logUtil_t.putF("NameSpace Request Size: " + String(keys.size()), Self, "toHashMap")
        End If
        If 1 Then
            Local i:Int = 0
            #jl6
            While i < keySize
            Local key:String = String(keyArray[i])
            Local anyType:Object = Self.getMap().get(key)
            Local className:String = String(JR.className(anyType))
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
                Self.logUtil_t.putF("Request Param Class: " + className, Self, "toHashMap")
            End If
            If (String(Self.getMap().get(key)) <> Null) Then
                Local value:String = String(Self.getMap().get(key))
                If JR.indexOf(key, NameSpaceRequestParamData_S.jc().NAME) < 0 Then
                    If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
                        Self.logUtil_t.putF((("Not NameSpace key: " + key) + " Value: ") + value, Self, "toHashMap()")
                    End If
                    hashMap_l.put(JR.newString(key), JR.newString(value))
                Else
                    document_l = Self.addNameSpace(JR.newString(key), JR.newString(value), document_l)
                End If
            ElseIf (String[](Self.getMap().get(key)) <> Null) Then
                Local values:String[] = String[](Self.getMap().get(key))
                If JR.indexOf(key, NameSpaceRequestParamData_S.jc().NAME) < 0 Then
                    If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
                        Self.logUtil_t.putF((("Not NameSpace key: " + key) + " Value: ") + values[0], Self, "toHashMap()")
                    End If
                    hashMap_l.put(JR.newString(key), JR.newString(values[0]))
                Else
                    document_l = Self.addNameSpace(JR.newString(key), JR.newString(values[0]), document_l)
                End If
            End If
                i :+ 1
            Wend
        End If
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
            Self.logUtil_t.putF((((("NameSpaceRequestParams: " + Self.getMap().toString()) + "~ntoHashMap(): ") + hashMap_l.toString()) + "~nDocument Created: ") + XmlDocumentHelper_S.toString(document_l), Self, "toHashMap()")
        End If
        hashMap_l.put(NameSpaceRequestParamData_S.jc().DOCUMENT, document_l)
        Return hashMap_l
    End Method
End Type

Type NameSpaceRequestParams_S
    Global jinst:NameSpaceRequestParams_S

    Function jc:NameSpaceRequestParams_S()
        If jinst = Null Then
            jinst = New NameSpaceRequestParams_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

