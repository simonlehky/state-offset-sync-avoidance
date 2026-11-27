function busObj = struct2bus(bus_name, struct)
    % create temporary bus from struct
    busInfo = Simulink.Bus.createObject(struct);
    tmpName = busInfo.busName;

    % rename it
    tmpBus = evalin('base', tmpName);
    assignin('base', bus_name, tmpBus);

    % clean temp variable
    evalin('base', "clear " + tmpName);

    busObj = evalin('base', bus_name);
end