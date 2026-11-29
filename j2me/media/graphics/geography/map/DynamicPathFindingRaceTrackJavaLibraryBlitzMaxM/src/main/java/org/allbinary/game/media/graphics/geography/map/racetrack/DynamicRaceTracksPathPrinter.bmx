' Generated Code Do Not Modify
' package org.allbinary.game.media.graphics.geography.map.racetrack
' juses RaceTracksPathPrinter LogUtil SmallIntegerSingletonFactory BasicGeographicMap PathGenerator RaceTrackRoadsGeographicMapCellHistoryFactory BasicArrayList JSystem CommonStrings Exception RaceTrackGeographicMapInterfaceFactoryInterface PathFindingInfo

Type DynamicRaceTracksPathPrinter Extends RaceTracksPathPrinter
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DynamicRaceTracksPathPrinter()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method

    Method jinit_DynamicRaceTracksPathPrinter:DynamicRaceTracksPathPrinter()
        Self.jinit_RaceTracksPathPrinter()
        Self.jfields_DynamicRaceTracksPathPrinter()
        Return Self
    End Method
    

    Method printAllPaths(raceTrackGeographicMapInterfaceFactoryInterface_l:RaceTrackGeographicMapInterfaceFactoryInterface, pathFindingInfo_l:PathFindingInfo, size:Int)
        Try
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                Local geographicMapInterface:BasicGeographicMap = raceTrackGeographicMapInterfaceFactoryInterface_l.getTrackInstance(SmallIntegerSingletonFactory_S.getInstance().getAt(index))
                Local list:BasicArrayList = PathGenerator_S.getInstance().createList(geographicMapInterface, RaceTrackRoadsGeographicMapCellHistoryFactory_S.getInstance(), pathFindingInfo_l, 10)
                JR.out_println("Track " + String(index))
                Self.printPaths(list)
                    index :+ 1
                Wend
            End If
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, commonStrings_l.PROCESS, e)
        End Try
    End Method
End Type

Type DynamicRaceTracksPathPrinter_S
    Global jinst:DynamicRaceTracksPathPrinter_S

    Function jc:DynamicRaceTracksPathPrinter_S()
        If jinst = Null Then
            jinst = New DynamicRaceTracksPathPrinter_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

