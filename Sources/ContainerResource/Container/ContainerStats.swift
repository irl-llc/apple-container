//===----------------------------------------------------------------------===//
// Copyright © 2026 Apple Inc. and the container project authors.
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//   https://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.
//===----------------------------------------------------------------------===//

import Foundation

/// Statistics for a container suitable for CLI display.
public struct ContainerStats: Sendable, Codable {
    /// CRI-compatible memory statistics derived from cgroup2 counters.
    public struct Memory: Sendable, Codable {
        /// Total memory usage in bytes (cgroup memory.current).
        public var usageBytes: UInt64
        /// Memory limit in bytes (cgroup memory.max).
        public var limitBytes: UInt64
        /// Active memory that cannot be reclaimed under pressure.
        /// Computed as `usageBytes - inactiveFileBytes`.
        /// The sole metric Kubernetes HPA/VPA uses for autoscaling.
        public var workingSetBytes: UInt64
        /// Remaining memory before hitting the limit.
        /// Computed as `limitBytes - workingSetBytes`.
        public var availableBytes: UInt64
        /// Inactive file-backed pages (subtracted from usage to derive working set).
        public var inactiveFileBytes: UInt64
        /// Anonymous (non-file-backed) resident memory in bytes.
        public var rssBytes: UInt64
        /// File-backed memory / page cache in bytes.
        public var cacheBytes: UInt64
        /// Cumulative minor page faults.
        public var pageFaults: UInt64
        /// Cumulative major page faults (required disk I/O).
        public var majorPageFaults: UInt64

        public init(
            usageBytes: UInt64,
            limitBytes: UInt64,
            workingSetBytes: UInt64,
            availableBytes: UInt64,
            inactiveFileBytes: UInt64,
            rssBytes: UInt64,
            cacheBytes: UInt64,
            pageFaults: UInt64,
            majorPageFaults: UInt64
        ) {
            self.usageBytes = usageBytes
            self.limitBytes = limitBytes
            self.workingSetBytes = workingSetBytes
            self.availableBytes = availableBytes
            self.inactiveFileBytes = inactiveFileBytes
            self.rssBytes = rssBytes
            self.cacheBytes = cacheBytes
            self.pageFaults = pageFaults
            self.majorPageFaults = majorPageFaults
        }
    }

    /// Swap usage statistics derived from cgroup2 counters.
    public struct Swap: Sendable, Codable {
        /// Swap space in use in bytes.
        public var usageBytes: UInt64
        /// Swap limit in bytes.
        public var limitBytes: UInt64
        /// Available swap (`limitBytes - usageBytes`).
        public var availableBytes: UInt64

        public init(usageBytes: UInt64, limitBytes: UInt64, availableBytes: UInt64) {
            self.usageBytes = usageBytes
            self.limitBytes = limitBytes
            self.availableBytes = availableBytes
        }
    }

    /// OOM and memory-pressure event counters from cgroup2 memory.events.
    public struct MemoryEvents: Sendable, Codable {
        /// Times cgroup reclaimed due to low memory.
        public var low: UInt64
        /// Times cgroup exceeded high memory limit.
        public var high: UInt64
        /// Times cgroup hit max memory limit.
        public var max: UInt64
        /// Times cgroup triggered OOM.
        public var oom: UInt64
        /// Processes killed by OOM killer.
        public var oomKill: UInt64

        public init(low: UInt64, high: UInt64, max: UInt64, oom: UInt64, oomKill: UInt64) {
            self.low = low
            self.high = high
            self.max = max
            self.oom = oom
            self.oomKill = oomKill
        }
    }

    /// Container ID
    public var id: String
    /// Physical memory usage in bytes
    public var memoryUsageBytes: UInt64?
    /// Memory limit in bytes
    public var memoryLimitBytes: UInt64?
    /// CRI-compatible memory breakdown including working set.
    public var memory: Memory?
    /// Swap usage statistics.
    public var swap: Swap?
    /// OOM and memory-pressure event counters.
    public var memoryEvents: MemoryEvents?
    /// CPU usage in microseconds
    public var cpuUsageUsec: UInt64?
    /// Network received bytes (sum of all interfaces)
    public var networkRxBytes: UInt64?
    /// Network transmitted bytes (sum of all interfaces)
    public var networkTxBytes: UInt64?
    /// Block I/O read bytes (sum of all devices)
    public var blockReadBytes: UInt64?
    /// Block I/O write bytes (sum of all devices)
    public var blockWriteBytes: UInt64?
    /// Number of processes in the container
    public var numProcesses: UInt64?

    public init(
        id: String,
        memoryUsageBytes: UInt64?,
        memoryLimitBytes: UInt64?,
        memory: Memory?,
        swap: Swap?,
        memoryEvents: MemoryEvents?,
        cpuUsageUsec: UInt64?,
        networkRxBytes: UInt64?,
        networkTxBytes: UInt64?,
        blockReadBytes: UInt64?,
        blockWriteBytes: UInt64?,
        numProcesses: UInt64?
    ) {
        self.id = id
        self.memoryUsageBytes = memoryUsageBytes
        self.memoryLimitBytes = memoryLimitBytes
        self.memory = memory
        self.swap = swap
        self.memoryEvents = memoryEvents
        self.cpuUsageUsec = cpuUsageUsec
        self.networkRxBytes = networkRxBytes
        self.networkTxBytes = networkTxBytes
        self.blockReadBytes = blockReadBytes
        self.blockWriteBytes = blockWriteBytes
        self.numProcesses = numProcesses
    }
}
