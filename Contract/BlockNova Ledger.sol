// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract BlockNovaLedger {

    struct Record {
        uint256 id;
        string data;
        uint256 timestamp;
    }

    mapping(uint256 => Record) public records;
    uint256 public nextId;

    // Function 1: Add a new record to the ledger
    function addRecord(string calldata _data) external {
        records[nextId] = Record(nextId, _data, block.timestamp);
        nextId++;
    }

    // Function 2: Retrieve a record by ID
    function getRecord(uint256 _id) external view returns (Record memory) {
        require(_id < nextId, "Record does not exist");
        return records[_id];
    }

    // Function 3: Update an existing record
    function updateRecord(uint256 _id, string calldata _newData) external {
        require(_id < nextId, "Record does not exist");
        records[_id].data = _newData;
        records[_id].timestamp = block.timestamp;
    }
}
