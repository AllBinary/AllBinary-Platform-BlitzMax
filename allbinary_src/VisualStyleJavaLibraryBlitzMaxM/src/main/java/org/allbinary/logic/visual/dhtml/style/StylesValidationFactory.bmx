' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.style
' juses LogUtil CommonStrings StylesData NodeList LogConfigTypes LogConfigTypeFactory XmlDocumentHelper Node DomSearchHelper StyleData BasicArrayList CssElementData CssElementsValidationFactory BasicArrayListD Document Exception NameSpaceRequestParamData HashMap

Type StylesValidationFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StylesValidationFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_StylesValidationFactory:StylesValidationFactory()
        Self.jfields_StylesValidationFactory()
        Return Self
    End Method
    

    Method getInstance:BasicArrayList(document_l:Document)
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Local nodeList_l:NodeList = document_l.getElementsByTagName(StylesData_S.getInstance().NAME)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("Style Present: " + XmlDocumentHelper_S.toString(document_l), Self, commonStrings_l.GET_INSTANCE)
        End If
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("Styles Present: " + JR.str(nodeList_l.getLength()), Self, commonStrings_l.GET_INSTANCE)
        End If
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < nodeList_l.getLength()
            Local stylesNode:Node = nodeList_l.item(index)
            Local styleNodeList:BasicArrayList = DomSearchHelper_S.getAllNodes(StyleData_S.getInstance().NAME, stylesNode.getChildNodes())
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("Number Of Style Nodes Present: " + String(styleNodeList.size()), Self, commonStrings_l.GET_INSTANCE)
            End If
            If 1 Then
                Local styleNodesIndex:Int = 0
                #jl2
                While styleNodesIndex < styleNodeList.size()
                Local styleNode:Node = Node(styleNodeList.get(styleNodesIndex))
                Local cssElementStyleNodeList:BasicArrayList = DomSearchHelper_S.getAllNodes(CssElementData_S.getInstance().NAME, styleNode.getChildNodes())
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Self.logUtil_t.putF("Number Of Element Nodes Present: " + String(cssElementStyleNodeList.size()), Self, commonStrings_l.GET_INSTANCE)
                End If
                Return CssElementsValidationFactory_S.getInstance(cssElementStyleNodeList)
                    styleNodesIndex :+ 1
                Wend
            End If
                index :+ 1
            Wend
        End If
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("No Style Present", Self, commonStrings_l.GET_INSTANCE)
        End If
        Return New BasicArrayListD.jinit_BasicArrayListD()
    End Method
End Type

Type StylesValidationFactory_S
    Global jinst:StylesValidationFactory_S
    Field instance:StylesValidationFactory

    Function jc:StylesValidationFactory_S()
        If jinst = Null Then
            jinst = New StylesValidationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New StylesValidationFactory.jinit_StylesValidationFactory()
    End Method
    

    Function getInstance:StylesValidationFactory()
        Return StylesValidationFactory_S.jc().instance
    End Function
    

    Function getInstance:BasicArrayList(hashMap_l:HashMap)
        Local stylesDocument:Document = Document(hashMap_l.get(NameSpaceRequestParamData_S.jc().DOCUMENT))
        Return StylesValidationFactory_S.getInstance().getInstance(stylesDocument)
    End Function
End Type

