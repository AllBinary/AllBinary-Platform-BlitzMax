' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses RTSLayerFormFactory LogUtil ScrollSelectionForm ABCustomItem RTSScrollSelectionFormFactory CommonStrings Exception ItemArraySingletonFactoryInterface RTSLayer

Type AdvancedRTSLayerFormFactory Extends RTSLayerFormFactory
    Field logUtil_t:LogUtil
    Field scrollSelectionForm_AdvancedRTSLayerFormFactory_t:ScrollSelectionForm

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AdvancedRTSLayerFormFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_AdvancedRTSLayerFormFactory:AdvancedRTSLayerFormFactory(label:String, itemArrayFactoryInterface:ItemArraySingletonFactoryInterface)
        Self.jinit_RTSLayerFormFactory()
        Self.jfields_AdvancedRTSLayerFormFactory()
        Local scrollSelectionForm_l:ScrollSelectionForm = ScrollSelectionForm(ScrollSelectionForm_S.getNullScrollSelectionForm())
        Try
            Local items:ABCustomItem[] = itemArrayFactoryInterface.getItems()
            scrollSelectionForm_l = ScrollSelectionForm(RTSScrollSelectionFormFactory_S.getInstance(label, items))
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings(CommonStrings_S.getInstance())
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.CONSTRUCTOR_t, e)
        End Try
        Self.scrollSelectionForm_AdvancedRTSLayerFormFactory_t = scrollSelectionForm_l
        Return Self
    End Method
    

    Method getInstance:ScrollSelectionForm(rtsLayer_l:RTSLayer)
        Return Self.scrollSelectionForm_AdvancedRTSLayerFormFactory_t
    End Method
End Type

Type AdvancedRTSLayerFormFactory_S
    Global jinst:AdvancedRTSLayerFormFactory_S

    Function jc:AdvancedRTSLayerFormFactory_S()
        If jinst = Null Then
            jinst = New AdvancedRTSLayerFormFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

