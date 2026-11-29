' Generated Code Do Not Modify
' package views.admin.customizers
' juses HttpStoreComponentView DomNodeInterface LogUtil CommonStrings BasicArrayList TransformInfoEntityBuilder TransformInfoInterface Exception TransformTemplateCustomizersData Node BasicArrayListD CustomizerTransformInfoData GLOBALS2 BodyData TitleData Arrays StringComparator ModDomHelper TransformTemplateCustomizerData TransformTemplateCustomizerUtil LogConfigTypes LogConfigTypeFactory Document

Type CustomizersView Extends HttpStoreComponentView Implements DomNodeInterface
    ' logUtil is the field of HttpStoreComponentView
    ' commonStrings is the field of HttpStoreComponentView
    Field customizersVector:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CustomizersView()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_CustomizersView:CustomizersView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Self.jfields_CustomizersView()
        Self.customizersVector = TransformInfoEntityBuilder_S.getInstance().getNames(Self.getWeblisketSession().getStoreName())
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Try
            Local node_l:Node = document_l.createElement(TransformTemplateCustomizersData_S.jc().NAME)
            Local unsortedCustomizerViewVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            Local size:Int = Self.customizersVector.size()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                Local viewName:String = String(Self.customizersVector.get(index))
                If (((JR.indexOf(viewName, CustomizerTransformInfoData_S.jc().NAME) > 0) And (JR.indexOf(viewName, GLOBALS2_S.jc().EDIT) > 0)) And (JR.indexOf(viewName, BodyData_S.getInstance().VIEWNAMEKEY) > 0)) And (JR.indexOf(viewName, TitleData_S.getInstance().VIEWNAMEKEY) > 0) Then
                    unsortedCustomizerViewVector.add(viewName)
                End If
                    index :+ 1
                Wend
            End If
            Local objectArray:Object[] = Object[](unsortedCustomizerViewVector.toArray())
            Arrays_S.sort(objectArray, New StringComparator.jinit_StringComparator())
            If 1 Then
                Local index:Int = 0
                #jl2
                While index < objectArray.Length
                Local viewName:String = String(objectArray[index])
                Local viewNameNode:Node = ModDomHelper_S.createNameValueNodes(document_l, TransformTemplateCustomizerData_S.jc().NAME, viewName, TransformTemplateCustomizerUtil_S.getInstance().getPageNameHack(viewName, Self.getWeblisketSession().getStoreName()))
                node_l.appendChild(viewNameNode)
                    index :+ 1
                Wend
            End If
            Return node_l
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().XSLLOGGINGERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, "toXmlNode", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method addDomNodeInterfaces()
        Self.addDomNodeInterface(DomNodeInterface(Self))
    End Method
    

    Method view:String()
        Try
            Self.addDomNodeInterfaces()
            Return Super.view()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "view()", e)
            End If
            Throw e
        End Try
        Return ""
    End Method
End Type

Type CustomizersView_S
    Global jinst:CustomizersView_S

    Function jc:CustomizersView_S()
        If jinst = Null Then
            jinst = New CustomizersView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

