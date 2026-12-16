' Generated Code Do Not Modify
' package org.allbinary.layer
' juses LayerManagerLoggingBase LogUtil StringMaker TsUtil AllBinaryLayer Exception StringUtil ABLayerManager CommonSeps JInteger

Type LayerManagerLogging Extends LayerManagerLoggingBase
    Field logUtil_t:LogUtil
    Field stringBuilder_LayerManagerLogging_t:StringMaker
    Field APPEND_LayerManagerLogging_f:String
    Field APPEND__LayerManagerLogging:String
    Field _AT__LayerManagerLogging:String
    Field ATTEMPT_REMOVE__LayerManagerLogging:String
    Field REMOVE__LayerManagerLogging:String
    Field REMOVE_LayerManagerLogging_f:String
    Field DID_NOT_REMOVE_LayerManagerLogging:String
    Field CLEAR_LayerManagerLogging_f:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LayerManagerLogging()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.stringBuilder_LayerManagerLogging_t = New StringMaker.jinit_StringMaker()
        Self.APPEND_LayerManagerLogging_f = "append"
        Self.APPEND__LayerManagerLogging = " append: "
        Self._AT__LayerManagerLogging = " at: "
        Self.ATTEMPT_REMOVE__LayerManagerLogging = " Remove Attempt: "
        Self.REMOVE__LayerManagerLogging = " Remove: "
        Self.REMOVE_LayerManagerLogging_f = "remove"
        Self.DID_NOT_REMOVE_LayerManagerLogging = " Did not remove: "
        Self.CLEAR_LayerManagerLogging_f = " Clear List"
    End Method

    Method jinit_LayerManagerLogging:LayerManagerLogging()
        Self.jinit_LayerManagerLoggingBase()
        Self.jfields_LayerManagerLogging()
        Return Self
    End Method
    

    Method append(layerInterface:AllBinaryLayer)
        Self.stringBuilder_LayerManagerLogging_t.delete_(0, Self.stringBuilder_LayerManagerLogging_t.length())
        Self.logUtil_t.putF(Self.stringBuilder_LayerManagerLogging_t.appendint(TsUtil_S.getInstance().hashCode(Self)).append(Self.APPEND__LayerManagerLogging).append(layerInterface.getName()).toString(), Self, Self.APPEND_LayerManagerLogging_f)
    End Method
    

    Method appendAt(layerInterface:AllBinaryLayer, index:Int)
        Self.stringBuilder_LayerManagerLogging_t.delete_(0, Self.stringBuilder_LayerManagerLogging_t.length())
        Self.logUtil_t.putF(Self.stringBuilder_LayerManagerLogging_t.appendint(TsUtil_S.getInstance().hashCode(Self)).append(Self.APPEND__LayerManagerLogging).append(layerInterface.getName()).append(Self._AT__LayerManagerLogging).appendint(index).toString(), Self, Self.APPEND_LayerManagerLogging_f)
    End Method
    

    Method remove(layerInterface:AllBinaryLayer)
        If layerInterface = Null Then
            Self.stringBuilder_LayerManagerLogging_t.delete_(0, Self.stringBuilder_LayerManagerLogging_t.length())
            Self.logUtil_t.putF(Self.stringBuilder_LayerManagerLogging_t.appendint(TsUtil_S.getInstance().hashCode(Self)).append(Self.ATTEMPT_REMOVE__LayerManagerLogging).append(StringUtil_S.getInstance().toString(layerInterface)).toString(), Self, Self.REMOVE_LayerManagerLogging_f)
        Else
            Self.stringBuilder_LayerManagerLogging_t.delete_(0, Self.stringBuilder_LayerManagerLogging_t.length())
            Self.logUtil_t.putF(Self.stringBuilder_LayerManagerLogging_t.appendint(TsUtil_S.getInstance().hashCode(Self)).append(Self.ATTEMPT_REMOVE__LayerManagerLogging).append(layerInterface.getName()).toString(), Self, Self.REMOVE_LayerManagerLogging_f)
        End If
    End Method
    

    Method removeResult(layerManager_l:ABLayerManager, layerInterface:AllBinaryLayer, result:Int)
        If layerInterface = Null Then
            Self.stringBuilder_LayerManagerLogging_t.delete_(0, Self.stringBuilder_LayerManagerLogging_t.length())
            Self.logUtil_t.putF(Self.stringBuilder_LayerManagerLogging_t.appendint(TsUtil_S.getInstance().hashCode(Self)).append(Self.REMOVE__LayerManagerLogging).append(StringUtil_S.getInstance().toString(layerInterface)).toString(), Self, Self.REMOVE_LayerManagerLogging_f)
        ElseIf result Then
            If LayerManagerLogging_S.jc().removeFailed Then
                Self.stringBuilder_LayerManagerLogging_t.delete_(0, Self.stringBuilder_LayerManagerLogging_t.length())
                Self.logUtil_t.putF(Self.stringBuilder_LayerManagerLogging_t.appendint(TsUtil_S.getInstance().hashCode(Self)).append(Self.REMOVE__LayerManagerLogging).append(layerInterface.getName()).toString(), Self, Self.REMOVE_LayerManagerLogging_f)
            End If
        Else
            Self.stringBuilder_LayerManagerLogging_t.delete_(0, Self.stringBuilder_LayerManagerLogging_t.length())
            Self.logUtil_t.putF(Self.stringBuilder_LayerManagerLogging_t.appendint(TsUtil_S.getInstance().hashCode(Self)).append(Self.DID_NOT_REMOVE_LayerManagerLogging).append(layerInterface.getName()).toString(), Self, Self.REMOVE_LayerManagerLogging_f)
            LayerManagerLogging_S.jc().removeFailed = True
        End If
    End Method
    

    Method log(layerManager_l:ABLayerManager)
        Self.stringBuilder_LayerManagerLogging_t.delete_(0, Self.stringBuilder_LayerManagerLogging_t.length())
        Local size:Int = layerManager_l.getSize()
        Local commonSeps_l:CommonSeps = CommonSeps_S.getInstance()
        Self.stringBuilder_LayerManagerLogging_t.append(JInteger_S.toHexString(TsUtil_S.getInstance().hashCode(layerManager_l))).append(commonSeps_l.COLON_SEP)
        Self.stringBuilder_LayerManagerLogging_t.appendint(size).append(commonSeps_l.COLON_SEP)
        Local allBinaryLayer_l:AllBinaryLayer
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            allBinaryLayer_l = (AllBinaryLayer(layerManager_l.getLayerAt(index)))
            Self.stringBuilder_LayerManagerLogging_t.append(allBinaryLayer_l.getName()).append(commonSeps_l.COMMA)
                index :+ 1
            Wend
        End If
        Self.logUtil_t.putF(Self.stringBuilder_LayerManagerLogging_t.toString(), Self, Self.REMOVE_LayerManagerLogging_f)
    End Method
    

    Method clear()
        Self.stringBuilder_LayerManagerLogging_t.delete_(0, Self.stringBuilder_LayerManagerLogging_t.length())
        Self.logUtil_t.putF(Self.stringBuilder_LayerManagerLogging_t.appendint(TsUtil_S.getInstance().hashCode(Self)).append(Self.CLEAR_LayerManagerLogging_f).toString(), Self, Self.CLEAR_LayerManagerLogging_f)
    End Method
End Type

Type LayerManagerLogging_S
    Global jinst:LayerManagerLogging_S
    Field instance:LayerManagerLogging
    Field removeFailed:Int

    Function jc:LayerManagerLogging_S()
        If jinst = Null Then
            jinst = New LayerManagerLogging_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New LayerManagerLogging.jinit_LayerManagerLogging()
        Self.removeFailed = False
    End Method
    

    Function getInstance:LayerManagerLogging()
        Return LayerManagerLogging_S.jc().instance
    End Function
End Type

