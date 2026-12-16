' Generated Code Do Not Modify
' package org.allbinary.layer
' juses LogUtil CommonStrings ABSystemWrapper TsUtil LayerManagerLoggingBase BasicArrayListD BasicArrayList SynchObject AllBinaryLayer Exception ABLayer Graphics

Type ABLayerManager Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field systemWrapper_LayerManager:ABSystemWrapper
    Field tsUtil_LayerManager_t:TsUtil
    Field layerManagerLogging_LayerManager:LayerManagerLoggingBase
    Field list_LayerManager_t:BasicArrayList
    Field anyType_LayerManager:SynchObject

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ABLayerManager()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.systemWrapper_LayerManager = ABSystemWrapper_S.getInstance()
        Self.tsUtil_LayerManager_t = TsUtil_S.getInstance()
        Self.list_LayerManager_t = New BasicArrayListD.jinit_BasicArrayListD()
        Self.anyType_LayerManager = New SynchObject.jinit_SynchObject()
    End Method
    

    Method jinit_ABLayerManager:ABLayerManager(layerManagerLogging:LayerManagerLoggingBase)
        Self.jfields_ABLayerManager()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR_t)
        Self.layerManagerLogging_LayerManager = layerManagerLogging
        Return Self
    End Method
    

    Method contains:Int(layerInterface:AllBinaryLayer)
        Return Self.list_LayerManager_t.contains(layerInterface)
    End Method
    

    Method update(layerInterface:AllBinaryLayer)
        Local had:Int = Self.list_LayerManager_t.remove(layerInterface)
        If had Then
            Local nextLayerInterface:AllBinaryLayer
            Local size:Int = Self.list_LayerManager_t.size()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                nextLayerInterface = AllBinaryLayer(Self.list_LayerManager_t.get(index))
                If layerInterface.getZP() > nextLayerInterface.getZP() Then
                    Self.list_LayerManager_t.addAt(index, layerInterface)
                    Return
                End If
                    index :+ 1
                Wend
            End If
            Self.list_LayerManager_t.add(layerInterface)
        End If
    End Method
    

    Method insert(layerInterface:AllBinaryLayer)
        Local nextLayerInterface:AllBinaryLayer
        Local size:Int = Self.list_LayerManager_t.size()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            nextLayerInterface = AllBinaryLayer(Self.list_LayerManager_t.get(index))
            If layerInterface.getZP() > nextLayerInterface.getZP() Then
                Self.appendAt(layerInterface, index)
                Return
            End If
                index :+ 1
            Wend
        End If
        Self.append(layerInterface)
    End Method
    

    Method append(layerInterface:AllBinaryLayer)
        Self.layerManagerLogging_LayerManager.append(layerInterface)
        Self.list_LayerManager_t.add(layerInterface)
    End Method
    

    Method appendAt(layerInterface:AllBinaryLayer, index:Int)
        Self.layerManagerLogging_LayerManager.appendAt(layerInterface, index)
        Self.list_LayerManager_t.addAt(index, layerInterface)
    End Method
    

    Method remove(layerInterface:AllBinaryLayer)
        If 1 Then
            Self.layerManagerLogging_LayerManager.remove(layerInterface)
            Local result:Int = Self.list_LayerManager_t.remove(layerInterface)
            Self.layerManagerLogging_LayerManager.removeResult(Self, layerInterface, result)
        End If
    End Method
    

    Method getLayerAt:ABLayer(index:Int)
        Return ABLayer(Self.list_LayerManager_t.objectArray[index])
    End Method
    

    Method getSize:Int()
        Return Self.list_LayerManager_t.size()
    End Method
    

    Method cleanup()
        If 1 Then
            Self.list_LayerManager_t.clear()
            Self.layerManagerLogging_LayerManager.clear()
            Self.tsUtil_LayerManager_t.gc()
            Self.tsUtil_LayerManager_t.gc()
        End If
    End Method
    

    Method paint(g:Graphics, x:Int, y:Int)
        If 1 Then
            Local comp:ABLayer
            If 1 Then
                Local index:Int = Self.list_LayerManager_t.size()
                #jl3
                While JR.preAddI(index, -1) >= 0
                comp = ABLayer(Self.list_LayerManager_t.objectArray[index])
                If (comp <> Null) And comp.isVisible() Then
                    comp.paint(g)
                End If
                Wend
            End If
        End If
    End Method
End Type

Type ABLayerManager_S
    Global jinst:ABLayerManager_S

    Function jc:ABLayerManager_S()
        If jinst = Null Then
            jinst = New ABLayerManager_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

