' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.style.css
' juses DomNodeInterface LogUtil CommonStrings BasicArrayList BasicArrayListD StringUtil DomSearchHelper DomData Node DomNodeHelper LogConfigTypes LogConfigTypeFactory StringMaker CssElementData CssElementsValidationFactory NodeList CssPropertiesValidationFactory Exception StdUtil HashMap ModDomHelper Document

Type CssElementView Extends JObject Implements DomNodeInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field TITLE_CssElementView_u5:String
    Field DESCRIPTION_CssElementView_u11:String
    Field value_CssElementView:String
    Field title_CssElementView_u0:String
    Field description_CssElementView_u0:String
    Field cssElementVector:BasicArrayList
    Field cssPropertyVector:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CssElementView()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.TITLE_CssElementView_u5 = "title"
        Self.DESCRIPTION_CssElementView_u11 = "description"
    End Method
    

    Method jinit_CssElementView:CssElementView()
        Self.jfields_CssElementView()
        Self.cssPropertyVector = New BasicArrayListD.jinit_BasicArrayListD()
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        Self.title_CssElementView_u0 = stringUtil_l.EMPTY_STRING
        Self.description_CssElementView_u0 = stringUtil_l.EMPTY_STRING
        Self.value_CssElementView = stringUtil_l.EMPTY_STRING
        Return Self
    End Method
    

    Method jinit_CssElementView:CssElementView(node_l:Node)
        Self.jfields_CssElementView()
        Try
            Local valueNode:Node = DomSearchHelper_S.getNode(DomData_S.jc().VALUE, node_l.getChildNodes())
            Self.value_CssElementView = DomNodeHelper_S.getTextNodeValue(valueNode)
            Local titleValueNode:Node = DomSearchHelper_S.getNodeNoThrow(Self.TITLE_CssElementView_u5, node_l.getChildNodes())
            If titleValueNode <> Null Then
                Self.title_CssElementView_u0 = DomNodeHelper_S.getTextNodeValue(titleValueNode)
            Else
                Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
                Self.title_CssElementView_u0 = stringUtil_l.EMPTY_STRING
            End If
            Local descriptionValueNode:Node = DomSearchHelper_S.getNodeNoThrow(Self.DESCRIPTION_CssElementView_u11, node_l.getChildNodes())
            If descriptionValueNode <> Null Then
                Self.description_CssElementView_u0 = DomNodeHelper_S.getTextNodeValue(descriptionValueNode)
            Else
                Self.description_CssElementView_u0 = StringUtil_S.getInstance().EMPTY_STRING
            End If
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Value: ").append(Self.value_CssElementView).append("~nTitle: ").append(Self.title_CssElementView_u0).append("~nDescription: ").append(Self.description_CssElementView_u0).toString(), Self, Self.commonStrings_t.CONSTRUCTOR)
            End If
            Local cssElementStyleNodeVector:BasicArrayList = DomSearchHelper_S.getAllNodes(CssElementData_S.getInstance().NAME, node_l.getChildNodes())
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("Child Css Elements: " + String(cssElementStyleNodeVector.size()), Self, "CssElementView()")
            End If
            Self.cssElementVector = CssElementsValidationFactory_S.getInstance(cssElementStyleNodeVector)
            Local nodeList_l:NodeList = node_l.getChildNodes()
            Self.cssPropertyVector = CssPropertiesValidationFactory_S.getInstance(nodeList_l)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put(New StringMaker.jinit_StringMaker().append("Value: ").append(Self.value_CssElementView).append("~nTitle: ").append(Self.title_CssElementView_u0).append("~nDescription: ").append(Self.description_CssElementView_u0).toString(), Self, Self.commonStrings_t.CONSTRUCTOR, e)
            End If
            Throw New Exception.jinit_Exception("CssElementView")
        End Try
        Return Self
    End Method
    

    Method getValue:String()
        Return Self.value_CssElementView
    End Method
    

    Method toHashMap:HashMap()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        hashMap_l.put(DomData_S.jc().VALUE, Self.value_CssElementView)
        hashMap_l.put(Self.TITLE_CssElementView_u5, Self.title_CssElementView_u0)
        hashMap_l.put(Self.DESCRIPTION_CssElementView_u11, Self.description_CssElementView_u0)
        Return hashMap_l
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local hashMap_l:HashMap = Self.toHashMap()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("CssView HashMap: " + hashMap_l.toString(), Self, "toXmlNode")
        End If
        Local node_l:Node = ModDomHelper_S.createNodeWithValueNodes(document_l, CssElementData_S.getInstance().NAME, hashMap_l)
        Local size:Int = Self.cssPropertyVector.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local cssPropertyDomNodeInterface:DomNodeInterface = DomNodeInterface(Self.cssPropertyVector.get(index))
            node_l.appendChild(cssPropertyDomNodeInterface.toXmlNode(document_l))
                index :+ 1
            Wend
        End If
        Local size2:Int = Self.cssElementVector.size()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size2
            Local cssElementDomNodeInterface:DomNodeInterface = DomNodeInterface(Self.cssElementVector.get(index))
            node_l.appendChild(cssElementDomNodeInterface.toXmlNode(document_l))
                index :+ 1
            Wend
        End If
        Return node_l
    End Method
End Type

Type CssElementView_S
    Global jinst:CssElementView_S

    Function jc:CssElementView_S()
        If jinst = Null Then
            jinst = New CssElementView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

