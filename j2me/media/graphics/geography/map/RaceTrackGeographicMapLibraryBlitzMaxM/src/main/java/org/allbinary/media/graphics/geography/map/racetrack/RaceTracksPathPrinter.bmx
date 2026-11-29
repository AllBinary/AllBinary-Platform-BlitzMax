' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.racetrack
' juses PreLogUtil StringMaker BasicArrayList JSystem CommonLabels

Type RaceTracksPathPrinter Extends JObject

    Method jinit_RaceTracksPathPrinter:RaceTracksPathPrinter()
        Return Self
    End Method
    

    Method printPath(list:BasicArrayList)
        Local size:Int = list.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local anyType:Object = list.get(index)
            PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append("pathList.add(cellPositionFactory.getInstance").append(anyType.toString()).append(");").toString(), Self, "printPath")
                index :+ 1
            Wend
        End If
    End Method
    

    Method printPaths(list:BasicArrayList)
        Local size:Int = list.size()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            JR.out_println(New StringMaker.jinit_StringMaker().append(" Path ").appendint(index).append(CommonLabels_S.getInstance().COLON_SEP).toString())
            Self.printPath(BasicArrayList(list.get(index)))
                index :+ 1
            Wend
        End If
    End Method
End Type

Type RaceTracksPathPrinter_S
    Global jinst:RaceTracksPathPrinter_S

    Function jc:RaceTracksPathPrinter_S()
        If jinst = Null Then
            jinst = New RaceTracksPathPrinter_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

