class Twitter {
    
    struct Tweet {
        var id: Int
        var time: Int
    }

    struct FeedCursor: Comparable {
        var tweetId: Int
        var userId: Int
        var time: Int
        var index: Int
        static func < (lhs: FeedCursor, rhs: FeedCursor) -> Bool {
        lhs.time < rhs.time
        }
    }

    struct MaxHeap<Element: Comparable> {
        var elements: [Element] = []
        
        init() {}
        
        var peek:  Element? {
            self.elements.first
        }
        
        var isEmpty: Bool {
            self.elements.isEmpty
        }
        
        var count: Int {
            self.elements.count
        }
        
        mutating func insert(_ item: Element) {
            self.elements.append(item)
            siftUp(from: elements.count - 1)
        }
        
        private mutating func siftUp(from index: Int) {
            var childIndex = index
            let childValue = elements[childIndex]
            
            while childIndex > 0 {
                let parentIndex = (childIndex - 1) / 2
                let parentValue = elements[parentIndex]
                
                if childValue > parentValue {
                    elements[childIndex] = parentValue
                    childIndex = parentIndex
                } else {
                    break
                }
            }
            
            elements[childIndex] = childValue
        }
        
        mutating func pop() -> Element? {
            guard !elements.isEmpty else {return nil}

            if elements.count == 1 {return elements.removeLast()}
            
            let top = elements.first
            elements[0] = elements.removeLast()
            siftDown(from: 0)
            return top
        }
        
        private mutating func siftDown(from index: Int) {
            guard elements.count > 0, index < elements.count else {return}
            var parentIndex = index
            let parentValue = elements[parentIndex]
            
            while parentIndex < elements.count {
                let leftChildIndex = (2 * parentIndex + 1)
                let rightChildIndex = (2 * parentIndex + 2)
                
                guard leftChildIndex < elements.count else {break}
                
                let leftChildValue = elements[leftChildIndex]
                var compareWithIndex = leftChildIndex
                
                if rightChildIndex < elements.count && elements[rightChildIndex] > leftChildValue {
                    compareWithIndex = rightChildIndex
                }
                
                if elements[compareWithIndex] > parentValue {
                    elements[parentIndex] = elements[compareWithIndex]
                    parentIndex = compareWithIndex
                } else {
                    break
                }
            }
            
            elements[parentIndex] = parentValue
        }
    }

    private var timeStamp = 0
    private var tweetsByUser: [Int: [Tweet]] = [:]
    private var followingUsers: [Int: Set<Int>] = [:]

    init() {}



    func postTweet(_ userId: Int, _ tweetId: Int) {
        timeStamp += 1
        tweetsByUser[userId, default: []].append(Tweet(id: tweetId, time: timeStamp))
    }


    // The logic here is to add every follower + self atleast one latest tweet to heap 
    // then add its previous index tweet to heap, so that get sorted in max. This continues 
    // until we reach 10 or maxHeap becomes empty
    func getNewsFeed(_ userId: Int) -> [Int] {

        var followersUserIds = followingUsers[userId] ?? []
        followersUserIds.insert(userId) // insert self also

        var heap = MaxHeap<FeedCursor>()
        for userId in followersUserIds {
            guard let tweets = tweetsByUser[userId], !tweets.isEmpty else {continue}    

            let lastIndex = tweets.count - 1
            let feed = FeedCursor(tweetId: tweets[lastIndex].id,
                                   userId: userId,
                                   time: tweets[lastIndex].time,
                                   index: lastIndex)
            heap.insert(feed)                                   
        }

        var feeds: [Int] = []
        feeds.reserveCapacity(10)

        while feeds.count < 10, let top = heap.pop() {
            feeds.append(top.tweetId)
            let nextIndex = top.index - 1
            if nextIndex >= 0, let tweets = tweetsByUser[top.userId]  {
                let feed = FeedCursor(tweetId:tweets[nextIndex].id,
                                   userId: top.userId,
                                   time: tweets[nextIndex].time,
                                   index: nextIndex)
                heap.insert(feed)
            }
        }

        
        return feeds
    }
    func follow(_ followerId: Int, _ followeeId: Int) {
        guard followerId != followeeId else { return }
        followingUsers[followerId, default: []].insert(followeeId)
    }

    func unfollow(_ followerId: Int, _ followeeId: Int) {
        guard followerId != followeeId else { return }
        followingUsers[followerId]?.remove(followeeId)
    }
}
