' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.template.customizer.widgets.title
' juses DomNodeInterface LogUtil CommonStrings DomSearchHelper TitleData Node DomData DomNodeHelper StringValidationUtil LogConfigTypes LogConfigTypeFactory Exception HashMap StdUtil ModDomHelper Document

Type TitleView Extends JObject Implements DomNodeInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field title_TitleView:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TitleView()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_TitleView:TitleView()
        Self.jfields_TitleView()
        Self.title_TitleView = TitleView_S.jc().NAME
        Return Self
    End Method
    

    Method jinit_TitleView:TitleView(node_l:Node)
        Self.jfields_TitleView()
        Local titleTextNode:Node = DomSearchHelper_S.getNode(TitleData_S.getInstance().TEXT, node_l.getChildNodes())
        Local valueNode:Node = DomSearchHelper_S.getNode(DomData_S.jc().VALUE, titleTextNode.getChildNodes())
        Self.title_TitleView = DomNodeHelper_S.getTextNodeValue(valueNode)
        If StringValidationUtil_S.getInstance().isEmpty(Self.title_TitleView) Then
            Self.title_TitleView = TitleView_S.jc().NAME
        End If
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("Title: " + Self.getTitle(), Self, "Consructor()")
        End If
        Return Self
    End Method
    

    Method jinit_TitleView:TitleView(hashMap_l:HashMap)
        Self.jfields_TitleView()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("HashMap: " + hashMap_l.toString(), Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Self.getFormData(hashMap_l)
        Return Self
    End Method
    

    Method getTitle:String()
        Return Self.title_TitleView
    End Method
    

    Method getFormData(hashMap_l:HashMap)
        Self.title_TitleView = String(hashMap_l.get(TitleData_S.getInstance().TEXT))
        If StringValidationUtil_S.getInstance().isEmpty(Self.title_TitleView) Then
            Self.title_TitleView = TitleView_S.jc().NAME
        End If
    End Method
    

    Method toHashMap:HashMap()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        hashMap_l.put(TitleData_S.getInstance().TEXT, Self.getTitle())
        Return hashMap_l
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local hashMap_l:HashMap = Self.toHashMap()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("TitleView HashMap: " + hashMap_l.toString(), Self, "toXmlNode()")
        End If
        Return ModDomHelper_S.createNameValueNodes(document_l, TitleData_S.getInstance().NAME, hashMap_l)
    End Method
End Type

Type TitleView_S
    Global jinst:TitleView_S
    Field NAME:String

    Function jc:TitleView_S()
        If jinst = Null Then
            jinst = New TitleView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "None"
    End Method
End Type

